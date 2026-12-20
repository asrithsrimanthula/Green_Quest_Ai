import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../../generated/protocol.dart';
import '../services/profile_service.dart';

/// Public and authenticated challenge exploration endpoint.
class ChallengeEndpoint extends Endpoint {
  /// Returns all environmental challenge categories ordered for display.
  Future<List<ChallengeCategory>> listCategories(Session session) async {
    return ChallengeCategory.db.find(
      session,
      orderBy: (t) => t.sortOrder,
    );
  }

  /// Lists active environmental challenges with filters and optional user status.
  Future<List<ChallengeWithStatusDto>> listChallenges(
    Session session, {
    int? categoryId,
    ChallengeDifficulty? difficulty,
    ChallengeFrequency? frequency,
    int? minXp,
    int? maxXp,
    String? search,
    String? statusFilter, // 'all', 'completed', 'pending', 'todo'
  }) async {
    final all = await Challenge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderByList: (t) => [t.isFeatured.desc(), t.xpReward.asc(), t.id.asc()],
    );

    final authUserId = session.authenticated?.authUserId;
    final statusByChallenge = <int, SubmissionStatus>{};
    final attemptsByChallenge = <int, int>{};
    final completedSet = <int>{};

    if (authUserId != null) {
      final profile = await ProfileService.ensureProfile(session, authUserId);
      final subs = await Submission.db.find(
        session,
        where: (t) => t.userProfileId.equals(profile.id!),
        orderBy: (t) => t.submittedAt.desc(),
      );
      for (final s in subs) {
        attemptsByChallenge[s.challengeId] =
            (attemptsByChallenge[s.challengeId] ?? 0) + 1;
        if (s.status == SubmissionStatus.approved) {
          completedSet.add(s.challengeId);
          statusByChallenge[s.challengeId] = SubmissionStatus.approved;
        } else {
          statusByChallenge.putIfAbsent(s.challengeId, () => s.status);
        }
      }
    }

    final q = search?.trim().toLowerCase() ?? '';
    final out = <ChallengeWithStatusDto>[];

    for (final c in all) {
      if (categoryId != null && c.categoryId != categoryId) continue;
      if (difficulty != null && c.difficulty != difficulty) continue;
      if (frequency != null && c.frequency != frequency) continue;
      if (minXp != null && c.xpReward < minXp) continue;
      if (maxXp != null && c.xpReward > maxXp) continue;
      if (q.isNotEmpty) {
        final hay = '${c.title} ${c.categoryName} ${c.description}'
            .toLowerCase();
        if (!hay.contains(q)) continue;
      }

      final completed = completedSet.contains(c.id);
      final latestStatus = statusByChallenge[c.id];
      final attempts = attemptsByChallenge[c.id] ?? 0;

      if (statusFilter != null &&
          statusFilter.isNotEmpty &&
          statusFilter != 'all') {
        if (statusFilter == 'completed' && !completed) continue;
        if (statusFilter == 'pending' &&
            (latestStatus != SubmissionStatus.pending &&
                latestStatus != SubmissionStatus.needsManualReview)) {
          continue;
        }
        if (statusFilter == 'todo' && (completed || attempts > 0)) continue;
      }

      out.add(
        ChallengeWithStatusDto(
          challenge: c,
          userStatus: latestStatus,
          userCompleted: completed,
          userAttempts: attempts,
        ),
      );
    }

    return out;
  }

  /// Fetches full details for a single challenge.
  Future<ChallengeWithStatusDto> getChallenge(
    Session session,
    int challengeId,
  ) async {
    final challenge = await Challenge.db.findById(session, challengeId);
    if (challenge == null || !challenge.isActive) {
      throw GreenQuestException(
        code: 'not_found',
        message: 'Challenge not found.',
      );
    }

    SubmissionStatus? status;
    var completed = false;
    var attempts = 0;

    final authUserId = session.authenticated?.authUserId;
    if (authUserId != null) {
      final profile = await ProfileService.ensureProfile(session, authUserId);
      final subs = await Submission.db.find(
        session,
        where: (t) =>
            t.userProfileId.equals(profile.id!) &
            t.challengeId.equals(challengeId),
        orderBy: (t) => t.submittedAt.desc(),
      );
      attempts = subs.length;
      if (subs.any((s) => s.status == SubmissionStatus.approved)) {
        completed = true;
        status = SubmissionStatus.approved;
      } else if (subs.isNotEmpty) {
        status = subs.first.status;
      }
    }

    return ChallengeWithStatusDto(
      challenge: challenge,
      userStatus: status,
      userCompleted: completed,
      userAttempts: attempts,
    );
  }
}
