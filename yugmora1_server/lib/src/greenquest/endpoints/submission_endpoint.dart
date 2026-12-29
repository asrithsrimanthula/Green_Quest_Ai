import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/ai_verification_client.dart';
import '../services/challenge_registration_service.dart';
import '../services/gamification_service.dart';
import '../services/profile_service.dart';

/// Handles authenticated evidence uploads, AI verification, and submission history.
class SubmissionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const Set<String> _allowedExtensions = {
    'jpg',
    'jpeg',
    'png',
    'webp',
  };

  static const Set<String> _allowedContentTypes = {
    'image/jpeg',
    'image/jpg',
    'image/png',
    'image/webp',
  };

  static const int _maxImageBytes = 8 * 1024 * 1024; // 8 MB

  /// Issues a server-scoped Serverpod Cloud Storage upload description.
  Future<UploadInitDto> createEvidenceUpload(
    Session session, {
    required int challengeId,
    required String fileName,
    required String contentType,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final profile = await ProfileService.ensureProfile(session, authUserId);

    final challenge = await Challenge.db.findById(session, challengeId);
    if (challenge == null || !challenge.isActive) {
      throw GreenQuestException(
        code: 'challenge_not_found',
        message: 'Selected challenge is unavailable.',
      );
    }

    final registered = await ChallengeRegistrationService.isRegistered(
      session,
      profile.id!,
      challengeId,
    );
    if (!registered) {
      throw GreenQuestException(
        code: 'not_registered',
        message:
            'Please apply/register for "${challenge.title}" before uploading evidence.',
      );
    }

    final normalizedType = contentType.trim().toLowerCase();
    if (!_allowedContentTypes.contains(normalizedType)) {
      throw GreenQuestException(
        code: 'invalid_file_type',
        message: 'Please upload a JPEG, PNG, or WebP photograph.',
      );
    }

    final ext = _safeExtension(fileName, normalizedType);
    final token = const Uuid().v4();
    final storagePath = 'evidence/${authUserId.uuid}/$token.$ext';

    final description = await session.storage.createUploadDescription(
      storageId: 'private',
      path: storagePath,
    );

    return UploadInitDto(
      uploadDescription: description,
      storagePath: storagePath,
      contentType: normalizedType,
    );
  }

  /// Finalizes an uploaded photo, runs AI verification & duplicate detection,
  /// stores metadata & fingerprints, and rewards XP atomically when approved.
  Future<SubmissionResultDto> submitEvidence(
    Session session, {
    required int challengeId,
    required String storagePath,
    String? description,
    String? locationLabel,
    bool isPublicConsent = false,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final profile = await ProfileService.ensureProfile(session, authUserId);

    // Ensure caller can only finalize paths scoped to their own user folder.
    final expectedPrefix = 'evidence/${authUserId.uuid}/';
    if (!storagePath.startsWith(expectedPrefix) || storagePath.contains('..')) {
      throw GreenQuestException(
        code: 'invalid_path',
        message: 'Invalid upload reference.',
      );
    }

    final challenge = await Challenge.db.findById(session, challengeId);
    if (challenge == null || !challenge.isActive) {
      throw GreenQuestException(
        code: 'challenge_not_found',
        message: 'Selected challenge is unavailable.',
      );
    }

    final registered = await ChallengeRegistrationService.isRegistered(
      session,
      profile.id!,
      challengeId,
    );
    if (!registered) {
      throw GreenQuestException(
        code: 'not_registered',
        message:
            'Please apply/register for "${challenge.title}" before submitting evidence.',
      );
    }

    final verifiedUpload = await session.storage.verifyUpload(
      storageId: 'private',
      path: storagePath,
    );
    if (!verifiedUpload) {
      final exists = await session.storage.fileExists(
        storageId: 'private',
        path: storagePath,
      );
      if (!exists) {
        throw GreenQuestException(
          code: 'upload_incomplete',
          message: 'Uploaded photo could not be verified. Please upload again.',
        );
      }
    }

    final ByteData byteData = await session.storage.retrieveFile(
      storageId: 'private',
      path: storagePath,
    );
    if (byteData.lengthInBytes == 0) {
      throw GreenQuestException(
        code: 'empty_file',
        message: 'The uploaded image file appears to be empty.',
      );
    }
    if (byteData.lengthInBytes > _maxImageBytes) {
      throw GreenQuestException(
        code: 'file_too_large',
        message: 'Image exceeds the 8 MB limit. Please upload a smaller photo.',
      );
    }

    final imageBytes = byteData.buffer.asUint8List(
      byteData.offsetInBytes,
      byteData.lengthInBytes,
    );

    final existingFingerprints = await ImageFingerprint.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 500,
    );

    final aiOutput = await AIVerificationClient.verifyEvidence(
      session,
      imageBytes: imageBytes,
      challenge: challenge,
      existingFingerprints: existingFingerprints,
      authUserId: authUserId,
    );

    final now = DateTime.now().toUtc();
    final safeDesc = _trimOptional(description, maxLength: 600);
    final safeLoc = _trimOptional(locationLabel, maxLength: 140);

    final initialStatus = _statusFromDecision(aiOutput.decision);

    final submission = await Submission.db.insertRow(
      session,
      Submission(
        authUserId: authUserId,
        userProfileId: profile.id!,
        challengeId: challenge.id!,
        imageStoragePath: storagePath,
        imageUrl: '/gq-media?path=${Uri.encodeQueryComponent(storagePath)}',
        description: safeDesc,
        locationLabel: safeLoc,
        status: initialStatus == SubmissionStatus.approved
            ? SubmissionStatus.aiVerified
            : initialStatus,
        xpAwarded: 0,
        isPublicConsent: isPublicConsent,
        aiConfidence: aiOutput.activityRelevanceScore,
        aiReason: aiOutput.reason,
        isFlaggedDuplicate: aiOutput.exactDuplicateFound,
        isFlaggedSimilar: aiOutput.similarImageFound,
        submittedAt: now,
      ),
    );

    final verification = await AIVerificationResult.db.insertRow(
      session,
      AIVerificationResult(
        submissionId: submission.id!,
        sha256Hash: aiOutput.sha256Hash,
        perceptualHash: aiOutput.perceptualHash,
        exactDuplicateFound: aiOutput.exactDuplicateFound,
        similarImageFound: aiOutput.similarImageFound,
        similarSubmissionId: aiOutput.similarSubmissionId,
        similarityScore: aiOutput.similarityScore,
        activityRelevanceScore: aiOutput.activityRelevanceScore,
        matchedLabels: jsonEncode(aiOutput.matchedLabels),
        decision: aiOutput.decision,
        reason: aiOutput.reason,
        modelVersion: aiOutput.modelVersion,
        analyzedAt: now,
      ),
    );

    await ImageFingerprint.db.insertRow(
      session,
      ImageFingerprint(
        submissionId: submission.id!,
        authUserId: authUserId,
        challengeId: challenge.id!,
        sha256Hash: aiOutput.sha256Hash,
        perceptualHash: aiOutput.perceptualHash,
        colorHistogram: aiOutput.colorHistogramJson,
        createdAt: now,
      ),
    );

    if (initialStatus == SubmissionStatus.approved) {
      final reward = await GamificationService.approveAndRewardSubmission(
        session,
        submissionId: submission.id!,
        targetStatus: SubmissionStatus.approved,
        reviewerNote: 'Auto-approved after AI verification.',
      );
      final updatedSub = await Submission.db.findById(session, submission.id!);
      return SubmissionResultDto(
        submission: updatedSub ?? submission,
        verification: verification,
        xpAwardedNow: reward.xpAwardedNow,
        newTotalXp: reward.newTotalXp,
        newLevel: reward.newLevel,
        newStreak: reward.newStreak,
        unlockedBadges: reward.unlockedBadges,
        message:
            'Awesome work! Your submission was approved and +${reward.xpAwardedNow} XP was awarded.',
      );
    }

    final msg = initialStatus == SubmissionStatus.rejected
        ? 'Submission rejected: exact duplicate image detected. No XP awarded.'
        : 'Submission received! It has been queued for manual review.';

    return SubmissionResultDto(
      submission: submission,
      verification: verification,
      xpAwardedNow: 0,
      newTotalXp: profile.totalXp,
      newLevel: profile.level,
      newStreak: profile.currentStreak,
      unlockedBadges: const [],
      message: msg,
    );
  }

  /// Returns the authenticated user's submission history with AI diagnostics.
  Future<List<SubmissionDetailDto>> mySubmissions(
    Session session, {
    int limit = 50,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final profile = await ProfileService.ensureProfile(session, authUserId);

    final subs = await Submission.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      orderBy: (t) => t.submittedAt.desc(),
      limit: limit.clamp(1, 100),
    );

    final out = <SubmissionDetailDto>[];
    for (final s in subs) {
      final challenge = await Challenge.db.findById(session, s.challengeId);
      final verification = await AIVerificationResult.db.findFirstRow(
        session,
        where: (t) => t.submissionId.equals(s.id!),
      );
      out.add(
        SubmissionDetailDto(
          submission: s,
          challengeTitle: challenge?.title ?? 'Challenge',
          challengeDifficulty:
              challenge?.difficulty ?? ChallengeDifficulty.easy,
          challengeCategory: challenge?.categoryName ?? 'Environment',
          challengeXp: challenge?.xpReward ?? 50,
          userDisplayName: profile.displayName,
          userUsername: profile.username,
          verification: verification,
        ),
      );
    }
    return out;
  }

  /// Securely returns a base64 data URI for a submission image belonging to the
  /// caller or an administrator (used for private evidence previews).
  Future<String> getEvidenceDataUri(
    Session session,
    int submissionId,
  ) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final profile = await ProfileService.ensureProfile(session, authUserId);
    final sub = await Submission.db.findById(session, submissionId);
    if (sub == null) {
      throw GreenQuestException(
        code: 'not_found',
        message: 'Submission not found.',
      );
    }

    final isOwner = sub.authUserId == authUserId;
    if (!isOwner && !profile.isAdmin) {
      throw GreenQuestException(
        code: 'forbidden',
        message: 'You do not have permission to view this image.',
      );
    }

    final data = await session.storage.retrieveFile(
      storageId: 'private',
      path: sub.imageStoragePath,
    );
    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    final ext = sub.imageStoragePath.split('.').last.toLowerCase();
    final mime = switch (ext) {
      'png' => 'image/png',
      'webp' => 'image/webp',
      _ => 'image/jpeg',
    };
    return 'data:$mime;base64,${base64Encode(bytes)}';
  }

  static SubmissionStatus _statusFromDecision(String decision) {
    switch (decision) {
      case 'approved':
        return SubmissionStatus.approved;
      case 'rejected':
        return SubmissionStatus.rejected;
      default:
        return SubmissionStatus.needsManualReview;
    }
  }

  static String _safeExtension(String fileName, String contentType) {
    final dot = fileName.lastIndexOf('.');
    if (dot != -1 && dot < fileName.length - 1) {
      final candidate = fileName.substring(dot + 1).toLowerCase();
      if (_allowedExtensions.contains(candidate)) {
        return candidate == 'jpeg' ? 'jpg' : candidate;
      }
    }
    switch (contentType) {
      case 'image/png':
        return 'png';
      case 'image/webp':
        return 'webp';
      default:
        return 'jpg';
    }
  }

  static String? _trimOptional(String? input, {required int maxLength}) {
    if (input == null) return null;
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;
    return trimmed.length <= maxLength
        ? trimmed
        : trimmed.substring(0, maxLength);
  }
}
