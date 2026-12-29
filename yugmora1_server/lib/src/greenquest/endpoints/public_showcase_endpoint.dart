import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../../generated/protocol.dart';
import '../services/gamification_service.dart';

/// Public, unauthenticated endpoints powering the GreenQuest AI landing page.
/// Never exposes private user emails, exact coordinates, or unconsented photos.
class PublicShowcaseEndpoint extends Endpoint {
  /// Returns recent approved & publicly consented achievements.
  /// When no real approved achievements exist yet, returns clearly labelled
  /// sample challenge examples (`isSampleExample: true`).
  Future<List<PublicAchievementDto>> getApprovedAchievements(
    Session session, {
    int limit = 16,
    int offset = 0,
  }) async {
    final safeLimit = limit.clamp(1, 50);
    final safeOffset = offset < 0 ? 0 : offset;

    final approvedSubs = await Submission.db.find(
      session,
      where: (t) =>
          t.status.equals(SubmissionStatus.approved) &
          t.isPublicConsent.equals(true),
      orderBy: (t) => t.reviewedAt.desc(),
      limit: safeLimit,
      offset: safeOffset,
    );

    final results = <PublicAchievementDto>[];
    for (final sub in approvedSubs) {
      final profile = await UserProfile.db.findById(session, sub.userProfileId);
      if (profile == null ||
          profile.isSuspended ||
          !profile.publicAchievementsOptIn) {
        continue;
      }
      final challenge = await Challenge.db.findById(session, sub.challengeId);
      if (challenge == null) continue;
      final category = await ChallengeCategory.db.findById(
        session,
        challenge.categoryId,
      );

      results.add(
        PublicAchievementDto(
          id: sub.id!,
          title: challenge.title,
          categoryName: challenge.categoryName,
          userDisplayName: profile.displayName,
          avatarUrl: profile.avatarUrl,
          xpEarned: sub.xpAwarded > 0 ? sub.xpAwarded : challenge.xpReward,
          difficulty: challenge.difficulty,
          achievedAt: sub.reviewedAt ?? sub.submittedAt,
          imageUrl: sub.imageUrl,
          badgeIconName: category?.iconName ?? 'eco',
          isSampleExample: false,
        ),
      );
    }

    if (results.isNotEmpty || safeOffset > 0) {
      return results;
    }

    // No real approved achievements exist yet: return clearly labelled sample
    // challenge examples sourced from real active challenges. Never impersonate
    // real user activity.
    final sampleChallenges = await Challenge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.isFeatured.desc(),
      limit: 8,
    );

    final now = DateTime.now().toUtc();
    return [
      for (var i = 0; i < sampleChallenges.length; i++)
        PublicAchievementDto(
          id: -(i + 1),
          title: sampleChallenges[i].title,
          categoryName: sampleChallenges[i].categoryName,
          userDisplayName: 'Sample Challenge Preview',
          xpEarned: sampleChallenges[i].xpReward,
          difficulty: sampleChallenges[i].difficulty,
          achievedAt: now,
          badgeIconName: _iconForCategory(sampleChallenges[i].categoryName),
          isSampleExample: true,
          sampleTag: 'Sample Challenge Example',
        ),
    ];
  }

  /// Returns a compact public leaderboard preview (only opted-in profiles).
  Future<List<LeaderboardRowDto>> getPublicLeaderboardPreview(
    Session session, {
    int limit = 5,
  }) async {
    final safeLimit = limit.clamp(1, 20);
    final profiles = await UserProfile.db.find(
      session,
      where: (t) =>
          t.isSuspended.equals(false) & t.publicProfileOptIn.equals(true),
      orderByList: (t) => [t.totalXp.desc(), t.completedCount.desc()],
      limit: safeLimit,
    );

    return [
      for (var i = 0; i < profiles.length; i++)
        LeaderboardRowDto(
          rank: i + 1,
          userProfileId: profiles[i].id!,
          displayName: profiles[i].displayName,
          username: profiles[i].username,
          college: profiles[i].college,
          avatarUrl: profiles[i].avatarUrl,
          level: profiles[i].level,
          xp: profiles[i].totalXp,
          completedCount: profiles[i].completedCount,
          isCurrentUser: false,
        ),
    ];
  }

  /// Returns a base64 data URI for a profile picture (DP) stored at
  /// `/gq-media?path=avatars/...`, enforcing public-profile privacy checks.
  Future<String?> getAvatarDataUri(
    Session session,
    String avatarUrl,
  ) async {
    final trimmed = avatarUrl.trim();
    if (trimmed.isEmpty) return null;

    String storagePath;
    if (trimmed.startsWith('/gq-media?')) {
      final uri = Uri.tryParse('http://localhost$trimmed');
      storagePath = uri?.queryParameters['path']?.trim() ?? '';
    } else {
      storagePath = trimmed;
    }

    if (storagePath.isEmpty ||
        storagePath.contains('..') ||
        !storagePath.startsWith('avatars/')) {
      return null;
    }

    final expectedUrl =
        '/gq-media?path=${Uri.encodeQueryComponent(storagePath)}';
    final owner = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.avatarUrl.equals(expectedUrl),
    );
    if (owner == null || owner.isSuspended) return null;

    final isPublic = owner.publicProfileOptIn || owner.publicAchievementsOptIn;
    if (!isPublic) {
      final authUserId = session.authenticated?.authUserId;
      if (authUserId == null) return null;
      if (owner.authUserId != authUserId) {
        final caller = await UserProfile.db.findFirstRow(
          session,
          where: (t) => t.authUserId.equals(authUserId),
        );
        if (!(caller?.isAdmin ?? false)) return null;
      }
    }

    final exists = await session.storage.fileExists(
      storageId: 'private',
      path: storagePath,
    );
    if (!exists) return null;

    final data = await session.storage.retrieveFile(
      storageId: 'private',
      path: storagePath,
    );
    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    final ext = storagePath.split('.').last.toLowerCase();
    final mime = switch (ext) {
      'png' => 'image/png',
      'webp' => 'image/webp',
      _ => 'image/jpeg',
    };
    return 'data:$mime;base64,${base64Encode(bytes)}';
  }

  /// Returns honest high-level platform stats for the landing page hero/about.
  Future<Map<String, int>> getPublicStats(Session session) async {
    final activeChallenges = await Challenge.db.count(
      session,
      where: (t) => t.isActive.equals(true),
    );
    final categories = await ChallengeCategory.db.count(session);
    final approvedActions = await Submission.db.count(
      session,
      where: (t) => t.status.equals(SubmissionStatus.approved),
    );
    final activeUsers = await UserProfile.db.count(
      session,
      where: (t) => t.isSuspended.equals(false),
    );
    final totalXpAwarded = await _sumXpAwarded(session);
    return {
      'activeChallenges': activeChallenges,
      'categories': categories,
      'approvedActions': approvedActions,
      'participants': activeUsers,
      'totalXpAwarded': totalXpAwarded,
    };
  }

  Future<int> _sumXpAwarded(Session session) async {
    final profiles = await UserProfile.db.find(
      session,
      where: (t) => t.isSuspended.equals(false),
    );
    var sum = 0;
    for (final p in profiles) {
      sum += p.totalXp;
    }
    return sum;
  }

  static String _iconForCategory(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('tree')) return 'park';
    if (lower.contains('waste')) return 'delete_sweep';
    if (lower.contains('plastic')) return 'block';
    if (lower.contains('water')) return 'water_drop';
    if (lower.contains('recycl')) return 'recycling';
    if (lower.contains('cleanup')) return 'cleaning_services';
    if (lower.contains('energy')) return 'bolt';
    return 'eco';
  }
}

/// Public helper exposing canonical difficulty XP schedule to clients.
extension DifficultyXpHelper on ChallengeDifficulty {
  int get canonicalXp => GamificationService.canonicalXpForDifficulty(this);
}
