import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Structured output returned by the AI verification pipeline.
class AIVerificationOutput {
  final String sha256Hash;
  final String perceptualHash;
  final String? colorHistogramJson;
  final bool exactDuplicateFound;
  final bool similarImageFound;
  final int? similarSubmissionId;
  final double similarityScore;
  final double activityRelevanceScore;
  final List<String> matchedLabels;
  final String decision; // 'approved', 'needsManualReview', 'rejected'
  final String reason;
  final String modelVersion;

  const AIVerificationOutput({
    required this.sha256Hash,
    required this.perceptualHash,
    required this.colorHistogramJson,
    required this.exactDuplicateFound,
    required this.similarImageFound,
    required this.similarSubmissionId,
    required this.similarityScore,
    required this.activityRelevanceScore,
    required this.matchedLabels,
    required this.decision,
    required this.reason,
    required this.modelVersion,
  });
}

/// Connects Serverpod securely to the Python AI verification microservice.
/// Falls back to honest Dart-side SHA-256 duplicate checks + manual review when
/// the Python service is offline, so submissions never silently crash.
class AIVerificationClient {
  AIVerificationClient._();

  static const String defaultAiUrl = 'http://127.0.0.1:8095';

  static Future<AIVerificationOutput> verifyEvidence(
    Session session, {
    required List<int> imageBytes,
    required Challenge challenge,
    required List<ImageFingerprint> existingFingerprints,
    required UuidValue authUserId,
  }) async {
    final shaHash = sha256.convert(imageBytes).toString();

    // Check exact duplicate against all existing fingerprints (same user & cross-user).
    ImageFingerprint? exactMatch;
    for (final fp in existingFingerprints) {
      if (fp.sha256Hash == shaHash) {
        exactMatch = fp;
        break;
      }
    }

    // Attempt to call Python AI microservice with API key authentication.
    final baseUrl = session.passwords['aiServiceUrl']?.trim().isNotEmpty == true
        ? session.passwords['aiServiceUrl']!.trim()
        : (Platform.environment['GREENQUEST_AI_URL']?.trim().isNotEmpty == true
              ? Platform.environment['GREENQUEST_AI_URL']!.trim()
              : defaultAiUrl);
    final apiKey =
        session.passwords['aiServiceApiKey']?.trim().isNotEmpty == true
        ? session.passwords['aiServiceApiKey']!.trim()
        : (Platform.environment['GREENQUEST_AI_API_KEY']?.trim().isNotEmpty ==
                  true
              ? Platform.environment['GREENQUEST_AI_API_KEY']!.trim()
              : 'greenquest-local-dev-key');

    String perceptualHash = '';
    String? histogramJson;
    double relevanceScore = 0.0;
    List<String> matchedLabels = const [];
    String modelVersion = 'dart-sha256-fallback-1.0';
    double bestSimilarity = 0.0;
    int? similarSubmissionId;
    bool aiServiceAvailable = false;

    try {
      final uri = Uri.parse('$baseUrl/verify');
      final response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'X-AI-Service-Key': apiKey,
            },
            body: jsonEncode({
              'image_base64': base64Encode(imageBytes),
              'challenge_title': challenge.title,
              'challenge_category': challenge.categoryName,
              'verification_keywords': challenge.verificationKeywords
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList(),
              'existing_fingerprints': existingFingerprints
                  .take(250)
                  .map(
                    (f) => {
                      'submission_id': f.submissionId,
                      'same_user': f.authUserId == authUserId,
                      'perceptual_hash': f.perceptualHash,
                      'color_histogram': f.colorHistogram,
                    },
                  )
                  .toList(),
            }),
          )
          .timeout(const Duration(seconds: 6));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        aiServiceAvailable = true;
        perceptualHash = (data['perceptual_hash'] as String?) ?? '';
        histogramJson = data['color_histogram'] != null
            ? jsonEncode(data['color_histogram'])
            : null;
        relevanceScore = ((data['activity_relevance_score'] as num?) ?? 0.0)
            .toDouble();
        matchedLabels = ((data['matched_labels'] as List<dynamic>?) ?? [])
            .map((e) => e.toString())
            .toList();
        bestSimilarity = ((data['similarity_score'] as num?) ?? 0.0).toDouble();
        similarSubmissionId = data['similar_submission_id'] as int?;
        modelVersion =
            (data['model_version'] as String?) ?? 'greenquest-python-ai-1.0';
      } else {
        session.log(
          'AI service returned HTTP ${response.statusCode}; using safe manual-review fallback.',
          level: LogLevel.warning,
        );
      }
    } catch (e) {
      session.log(
        'AI service unavailable ($e); using SHA-256 check + manual-review fallback.',
        level: LogLevel.info,
      );
    }

    // If Python didn't compute perceptual hash similarity, compare locally when possible.
    if (perceptualHash.isEmpty) {
      perceptualHash = shaHash.substring(0, 16);
    } else if (!aiServiceAvailable) {
      for (final fp in existingFingerprints) {
        final dist = _hammingDistanceHex(perceptualHash, fp.perceptualHash);
        final sim = max(0.0, 1.0 - (dist / 64.0));
        if (sim > bestSimilarity) {
          bestSimilarity = sim;
          similarSubmissionId = fp.submissionId;
        }
      }
    }

    final exactDup = exactMatch != null;
    final similarFlag = !exactDup && bestSimilarity >= 0.86;

    // Conservative, transparent decision logic — never falsely labels similar
    // photos as fraud, and never claims an image alone proves an activity occurred.
    String decision;
    String reason;

    final expectedCues = challenge.verificationKeywords
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .take(5)
        .join(', ');
    final challengeRef = expectedCues.isEmpty
        ? '"${challenge.title}" (${challenge.categoryName})'
        : '"${challenge.title}" (${challenge.categoryName}; expected cues: $expectedCues)';

    if (exactDup) {
      decision = 'rejected';
      final isSameUser = exactMatch.authUserId == authUserId;
      reason = isSameUser
          ? 'Exact duplicate detected for $challengeRef (SHA-256 matches your earlier submission #${exactMatch.submissionId}). Please upload a new photograph of your completed activity.'
          : 'Exact duplicate file detected for $challengeRef (SHA-256 matches submission #${exactMatch.submissionId}). Flagged to prevent duplicate XP rewards.';
    } else if (similarFlag) {
      decision = 'needsManualReview';
      final pct = (bestSimilarity * 100).round();
      reason =
          'Visually similar image signal ($pct% match with submission #$similarSubmissionId) for $challengeRef. Different users may legitimately photograph the same public event, so this submission is queued for manual review rather than auto-rejected.';
    } else if (!aiServiceAvailable) {
      decision = 'needsManualReview';
      reason =
          'No exact SHA-256 duplicate found for $challengeRef. Automated visual verification service is currently offline, so this submission is queued for administrator review. Remember: photos are supporting signals and do not alone prove activity completion.';
    } else if (relevanceScore >= 0.65) {
      decision = 'approved';
      final pct = (relevanceScore * 100).round();
      final labelHint = matchedLabels.isEmpty
          ? 'category visual cues'
          : matchedLabels.join(', ');
      reason =
          'Visual relevance score $pct% for $challengeRef matched supporting signals ($labelHint). No exact or near-duplicate image detected. Auto-approved for XP; administrators may still audit submissions.';
    } else {
      decision = 'needsManualReview';
      final pct = (relevanceScore * 100).round();
      reason =
          'Visual relevance score ($pct%) is below the automatic approval threshold for $challengeRef. Please ensure your photo clearly shows the required evidence (${challenge.requiredEvidence}). Queued for manual review with no penalty.';
    }

    return AIVerificationOutput(
      sha256Hash: shaHash,
      perceptualHash: perceptualHash,
      colorHistogramJson: histogramJson,
      exactDuplicateFound: exactDup,
      similarImageFound: similarFlag,
      similarSubmissionId:
          exactMatch?.submissionId ??
          (similarFlag ? similarSubmissionId : null),
      similarityScore: exactDup ? 1.0 : bestSimilarity,
      activityRelevanceScore: relevanceScore,
      matchedLabels: matchedLabels,
      decision: decision,
      reason: reason,
      modelVersion: modelVersion,
    );
  }

  static int _hammingDistanceHex(String a, String b) {
    final len = min(a.length, b.length);
    var dist = 0;
    for (var i = 0; i < len; i++) {
      final na = int.tryParse(a[i], radix: 16) ?? 0;
      final nb = int.tryParse(b[i], radix: 16) ?? 0;
      var xor = na ^ nb;
      while (xor != 0) {
        dist += xor & 1;
        xor >>= 1;
      }
    }
    return dist;
  }
}
