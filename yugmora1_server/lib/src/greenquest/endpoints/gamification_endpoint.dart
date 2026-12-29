import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/gamification_service.dart';
import '../services/profile_service.dart';

/// Dashboard, XP/badges, leaderboard, real-time updates, profile & friends.
class GamificationEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns personalized dashboard summary for the authenticated user.
  Future<DashboardSummaryDto> getDashboard(Session session) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final profile = await ProfileService.ensureProfile(session, authUserId);

    final pendingCount = await Submission.db.count(
      session,
      where: (t) =>
          t.userProfileId.equals(profile.id!) &
          (t.status.equals(SubmissionStatus.pending) |
              t.status.equals(SubmissionStatus.needsManualReview)),
    );

    final rank = await GamificationService.computeGlobalRank(session, profile);
    final xpNext = GamificationService.xpThresholdForLevel(profile.level + 1);
    final progress = GamificationService.levelProgressRatio(
      profile.totalXp,
      profile.level,
    );

    final badgeProgress = await _buildBadgeProgress(session, profile);
    final recentSubs = await _recentSubmissionDetails(
      session,
      profile,
      limit: 6,
    );
    final recentTxs = await XPTransaction.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      orderBy: (t) => t.createdAt.desc(),
      limit: 8,
    );

    final allChallenges = await Challenge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderByList: (t) => [t.isFeatured.desc(), t.xpReward.asc()],
    );
    final userSubs = await Submission.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      orderBy: (t) => t.submittedAt.desc(),
    );
    final completedIds = userSubs
        .where((s) => s.status == SubmissionStatus.approved)
        .map((s) => s.challengeId)
        .toSet();
    final statusMap = <int, SubmissionStatus>{};
    final countMap = <int, int>{};
    for (final s in userSubs) {
      countMap[s.challengeId] = (countMap[s.challengeId] ?? 0) + 1;
      if (s.status == SubmissionStatus.approved) {
        statusMap[s.challengeId] = SubmissionStatus.approved;
      } else {
        statusMap.putIfAbsent(s.challengeId, () => s.status);
      }
    }

    ChallengeWithStatusDto wrap(Challenge c) => ChallengeWithStatusDto(
      challenge: c,
      userStatus: statusMap[c.id],
      userCompleted: completedIds.contains(c.id),
      userAttempts: countMap[c.id] ?? 0,
    );

    final recommended = allChallenges
        .where((c) => !completedIds.contains(c.id))
        .take(4)
        .map(wrap)
        .toList();
    final weekly = allChallenges
        .where((c) => c.frequency == ChallengeFrequency.weekly)
        .map(wrap)
        .toList();
    final monthly = allChallenges
        .where((c) => c.frequency == ChallengeFrequency.monthly)
        .map(wrap)
        .toList();

    final leaderboardPreview = await getLeaderboard(
      session,
      scope: LeaderboardScope.global,
      period: LeaderboardPeriod.allTime,
      limit: 5,
    );

    return DashboardSummaryDto(
      profile: profile,
      pendingCount: pendingCount,
      xpForNextLevel: xpNext,
      levelProgressRatio: progress,
      currentRank: rank,
      earnedBadges: badgeProgress,
      recentSubmissions: recentSubs,
      recentTransactions: recentTxs,
      recommendedChallenges: recommended,
      weeklyChallenges: weekly,
      monthlyChallenges: monthly,
      leaderboardPreview: leaderboardPreview,
    );
  }

  /// Queries Global, College, or Friends leaderboard across Weekly, Monthly, or All-Time.
  Future<List<LeaderboardRowDto>> getLeaderboard(
    Session session, {
    LeaderboardScope scope = LeaderboardScope.global,
    LeaderboardPeriod period = LeaderboardPeriod.allTime,
    String? search,
    int limit = 50,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final current = await ProfileService.ensureProfile(session, authUserId);

    final allProfiles = await UserProfile.db.find(
      session,
      where: (t) => t.isSuspended.equals(false),
    );
    final profileById = {for (final p in allProfiles) p.id!: p};

    Set<int>? allowedIds;
    if (scope == LeaderboardScope.college) {
      final myCollege = current.college?.trim().toLowerCase();
      if (myCollege == null || myCollege.isEmpty) {
        return [
          LeaderboardRowDto(
            rank: 1,
            userProfileId: current.id!,
            displayName: current.displayName,
            username: current.username,
            college: current.college,
            avatarUrl: current.avatarUrl,
            level: current.level,
            xp: current.totalXp,
            completedCount: current.completedCount,
            isCurrentUser: true,
          ),
        ];
      }
      allowedIds = allProfiles
          .where((p) => p.college?.trim().toLowerCase() == myCollege)
          .map((p) => p.id!)
          .toSet();
    } else if (scope == LeaderboardScope.friends) {
      final edges = await Friendship.db.find(
        session,
        where: (t) =>
            t.requesterProfileId.equals(current.id!) |
            t.addresseeProfileId.equals(current.id!),
      );
      allowedIds = {current.id!};
      for (final e in edges) {
        allowedIds.add(e.requesterProfileId);
        allowedIds.add(e.addresseeProfileId);
      }
    }

    final rows = <LeaderboardRowDto>[];
    if (period == LeaderboardPeriod.allTime) {
      final filtered =
          allProfiles.where((p) {
            if (allowedIds != null && !allowedIds.contains(p.id)) return false;
            return p.id == current.id || p.publicProfileOptIn;
          }).toList()..sort((a, b) {
            final xpCmp = b.totalXp.compareTo(a.totalXp);
            if (xpCmp != 0) return xpCmp;
            return b.completedCount.compareTo(a.completedCount);
          });

      for (var i = 0; i < filtered.length; i++) {
        final p = filtered[i];
        rows.add(
          LeaderboardRowDto(
            rank: i + 1,
            userProfileId: p.id!,
            displayName: p.displayName,
            username: p.username,
            college: p.college,
            avatarUrl: p.avatarUrl,
            level: p.level,
            xp: p.totalXp,
            completedCount: p.completedCount,
            isCurrentUser: p.id == current.id,
          ),
        );
      }
    } else {
      final now = DateTime.now().toUtc();
      final key = period == LeaderboardPeriod.weekly
          ? GamificationService.weeklyPeriodKey(now)
          : GamificationService.monthlyPeriodKey(now);

      final entries = await LeaderboardEntry.db.find(
        session,
        where: (t) => t.period.equals(period) & t.periodKey.equals(key),
        orderByList: (t) => [t.xp.desc(), t.completedCount.desc()],
      );

      final includedIds = <int>{};
      var rank = 1;
      for (final e in entries) {
        final p = profileById[e.userProfileId];
        if (p == null) continue;
        if (allowedIds != null && !allowedIds.contains(p.id)) continue;
        if (p.id != current.id && !p.publicProfileOptIn) continue;
        includedIds.add(p.id!);
        rows.add(
          LeaderboardRowDto(
            rank: rank++,
            userProfileId: p.id!,
            displayName: p.displayName,
            username: p.username,
            college: p.college,
            avatarUrl: p.avatarUrl,
            level: p.level,
            xp: e.xp,
            completedCount: e.completedCount,
            isCurrentUser: p.id == current.id,
          ),
        );
      }

      if (!includedIds.contains(current.id)) {
        rows.add(
          LeaderboardRowDto(
            rank: rank,
            userProfileId: current.id!,
            displayName: current.displayName,
            username: current.username,
            college: current.college,
            avatarUrl: current.avatarUrl,
            level: current.level,
            xp: 0,
            completedCount: 0,
            isCurrentUser: true,
          ),
        );
      }
    }

    final q = search?.trim().toLowerCase() ?? '';
    final filteredRows = q.isEmpty
        ? rows
        : rows
              .where(
                (r) =>
                    r.displayName.toLowerCase().contains(q) ||
                    r.username.toLowerCase().contains(q) ||
                    (r.college?.toLowerCase().contains(q) ?? false),
              )
              .toList();

    return filteredRows.take(limit.clamp(1, 100)).toList();
  }

  /// Real-time Serverpod stream emitting refresh signals whenever rankings change.
  Stream<TimeSeriesPointDto> leaderboardUpdates(Session session) async* {
    final stream = session.messages.createStream<TimeSeriesPointDto>(
      GamificationService.leaderboardChannel,
    );
    await for (final event in stream) {
      yield event;
    }
  }

  /// Returns full profile, badges, approved gallery, and XP history.
  Future<ProfileOverviewDto> getProfile(
    Session session, {
    int? userProfileId,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final current = await ProfileService.ensureProfile(session, authUserId);

    final target = userProfileId == null || userProfileId == current.id
        ? current
        : await UserProfile.db.findById(session, userProfileId);

    if (target == null || target.isSuspended) {
      throw GreenQuestException(
        code: 'not_found',
        message: 'User profile not found.',
      );
    }

    final isSelf = target.id == current.id;
    if (!isSelf && !target.publicProfileOptIn && !current.isAdmin) {
      throw GreenQuestException(
        code: 'private_profile',
        message: 'This user has set their profile to private.',
      );
    }

    final rank = await GamificationService.computeGlobalRank(session, target);
    final badges = await _buildBadgeProgress(session, target);

    final gallerySubs = await Submission.db.find(
      session,
      where: (t) => isSelf
          ? (t.userProfileId.equals(target.id!) &
                t.status.equals(SubmissionStatus.approved))
          : (t.userProfileId.equals(target.id!) &
                t.status.equals(SubmissionStatus.approved) &
                t.isPublicConsent.equals(true)),
      orderBy: (t) => t.reviewedAt.desc(),
      limit: 24,
    );
    final gallery = <SubmissionDetailDto>[];
    for (final s in gallerySubs) {
      final challenge = await Challenge.db.findById(session, s.challengeId);
      gallery.add(
        SubmissionDetailDto(
          submission: s,
          challengeTitle: challenge?.title ?? 'Challenge',
          challengeDifficulty:
              challenge?.difficulty ?? ChallengeDifficulty.easy,
          challengeCategory: challenge?.categoryName ?? 'Environment',
          challengeXp: challenge?.xpReward ?? 50,
          userDisplayName: target.displayName,
          userUsername: target.username,
        ),
      );
    }

    final transactions = isSelf
        ? await XPTransaction.db.find(
            session,
            where: (t) => t.userProfileId.equals(target.id!),
            orderBy: (t) => t.createdAt.desc(),
            limit: 30,
          )
        : <XPTransaction>[];

    final friendCount = await Friendship.db.count(
      session,
      where: (t) =>
          t.requesterProfileId.equals(target.id!) |
          t.addresseeProfileId.equals(target.id!),
    );

    return ProfileOverviewDto(
      profile: target,
      currentRank: rank,
      xpForNextLevel: GamificationService.xpThresholdForLevel(target.level + 1),
      levelProgressRatio: GamificationService.levelProgressRatio(
        target.totalXp,
        target.level,
      ),
      badges: badges,
      approvedGallery: gallery,
      recentTransactions: transactions,
      friendCount: friendCount,
      isSelf: isSelf,
    );
  }

  /// Updates permitted profile fields and privacy settings.
  Future<UserProfile> updateProfile(
    Session session, {
    required String displayName,
    String? bio,
    String? college,
    String? community,
    bool publicAchievementsOptIn = true,
    bool publicProfileOptIn = true,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final current = await ProfileService.ensureProfile(session, authUserId);

    final safeName = displayName.trim();
    if (safeName.length < 2 || safeName.length > 60) {
      throw GreenQuestException(
        code: 'invalid_name',
        message: 'Display name must be between 2 and 60 characters.',
      );
    }

    return UserProfile.db.updateRow(
      session,
      current.copyWith(
        displayName: safeName,
        bio: _clean(bio, 280),
        college: _clean(college, 120),
        community: _clean(community, 120),
        publicAchievementsOptIn: publicAchievementsOptIn,
        publicProfileOptIn: publicProfileOptIn,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  static const Set<String> _avatarExtensions = {
    'jpg',
    'jpeg',
    'png',
    'webp',
  };

  static const Set<String> _avatarContentTypes = {
    'image/jpeg',
    'image/jpg',
    'image/png',
    'image/webp',
  };

  static const int _maxAvatarBytes = 4 * 1024 * 1024; // 4 MB

  /// Issues a user-scoped Serverpod Cloud Storage upload description for a
  /// profile display picture (DP).
  Future<UploadInitDto> createAvatarUpload(
    Session session, {
    required String fileName,
    required String contentType,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    await ProfileService.ensureProfile(session, authUserId);

    final normalizedType = contentType.trim().toLowerCase();
    if (!_avatarContentTypes.contains(normalizedType)) {
      throw GreenQuestException(
        code: 'invalid_file_type',
        message: 'Please choose a JPEG, PNG, or WebP profile picture.',
      );
    }

    final ext = _safeAvatarExtension(fileName, normalizedType);
    final token = const Uuid().v4();
    final storagePath = 'avatars/${authUserId.uuid}/$token.$ext';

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

  /// Finalizes an uploaded profile picture (DP) and updates `profile.avatarUrl`.
  Future<UserProfile> setAvatar(
    Session session, {
    required String storagePath,
  }) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final profile = await ProfileService.ensureProfile(session, authUserId);

    final expectedPrefix = 'avatars/${authUserId.uuid}/';
    if (!storagePath.startsWith(expectedPrefix) || storagePath.contains('..')) {
      throw GreenQuestException(
        code: 'invalid_path',
        message: 'Invalid profile picture upload reference.',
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
          message:
              'Profile picture upload could not be verified. Please retry.',
        );
      }
    }

    final byteData = await session.storage.retrieveFile(
      storageId: 'private',
      path: storagePath,
    );
    if (byteData.lengthInBytes == 0) {
      throw GreenQuestException(
        code: 'empty_file',
        message: 'The selected image file appears to be empty.',
      );
    }
    if (byteData.lengthInBytes > _maxAvatarBytes) {
      try {
        await session.storage.deleteFile(
          storageId: 'private',
          path: storagePath,
        );
      } catch (_) {}
      throw GreenQuestException(
        code: 'file_too_large',
        message: 'Profile picture must be smaller than 4 MB.',
      );
    }

    final previousUrl = profile.avatarUrl;
    final newUrl = '/gq-media?path=${Uri.encodeQueryComponent(storagePath)}';
    final updated = await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        avatarUrl: newUrl,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await _deletePreviousAvatar(session, previousUrl, expectedPrefix);
    return updated;
  }

  /// Removes the caller's profile picture (DP) and restores initials.
  Future<UserProfile> removeAvatar(Session session) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final profile = await ProfileService.ensureProfile(session, authUserId);
    final expectedPrefix = 'avatars/${authUserId.uuid}/';
    final previousUrl = profile.avatarUrl;

    final updated = await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        avatarUrl: null,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    await _deletePreviousAvatar(session, previousUrl, expectedPrefix);
    return updated;
  }

  Future<void> _deletePreviousAvatar(
    Session session,
    String? previousUrl,
    String expectedPrefix,
  ) async {
    if (previousUrl == null || !previousUrl.startsWith('/gq-media?')) return;
    try {
      final uri = Uri.parse('http://localhost$previousUrl');
      final oldPath = uri.queryParameters['path']?.trim() ?? '';
      if (oldPath.startsWith(expectedPrefix) && !oldPath.contains('..')) {
        await session.storage.deleteFile(
          storageId: 'private',
          path: oldPath,
        );
      }
    } catch (_) {
      // Best-effort cleanup only.
    }
  }

  static String _safeAvatarExtension(String fileName, String contentType) {
    final dot = fileName.lastIndexOf('.');
    if (dot != -1 && dot < fileName.length - 1) {
      final candidate = fileName.substring(dot + 1).toLowerCase();
      if (_avatarExtensions.contains(candidate)) {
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

  /// Adds another user by username to the caller's friends leaderboard.
  Future<bool> addFriendByUsername(Session session, String username) async {
    final authUserId = ProfileService.requireAuthUserId(session);
    final current = await ProfileService.ensureProfile(session, authUserId);

    final cleanHandle = username.trim().toLowerCase();
    if (cleanHandle.isEmpty) {
      throw GreenQuestException(
        code: 'invalid_username',
        message: 'Please enter a username.',
      );
    }

    final target = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.username.equals(cleanHandle),
    );
    if (target == null || target.isSuspended) {
      throw GreenQuestException(
        code: 'user_not_found',
        message: 'No active user found with username "@$cleanHandle".',
      );
    }
    if (target.id == current.id) {
      throw GreenQuestException(
        code: 'self_friend',
        message: 'You are already on your friends leaderboard!',
      );
    }

    final existing = await Friendship.db.findFirstRow(
      session,
      where: (t) =>
          (t.requesterProfileId.equals(current.id!) &
              t.addresseeProfileId.equals(target.id!)) |
          (t.requesterProfileId.equals(target.id!) &
              t.addresseeProfileId.equals(current.id!)),
    );
    if (existing != null) return true;

    await Friendship.db.insertRow(
      session,
      Friendship(
        requesterProfileId: current.id!,
        addresseeProfileId: target.id!,
        status: 'accepted',
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return true;
  }

  Future<List<BadgeProgressDto>> _buildBadgeProgress(
    Session session,
    UserProfile profile,
  ) async {
    final badges = await Badge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.threshold,
    );
    final earned = await UserBadge.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
    );
    final earnedMap = {for (final e in earned) e.badgeId: e.earnedAt};

    return badges.map((b) {
      final currentVal = switch (b.milestoneType) {
        'completions' => profile.completedCount,
        'xp' => profile.totalXp,
        'streak' => profile.longestStreak,
        _ => 0,
      };
      return BadgeProgressDto(
        badge: b,
        earned: earnedMap.containsKey(b.id),
        earnedAt: earnedMap[b.id],
        currentValue: currentVal,
        targetValue: b.threshold,
      );
    }).toList();
  }

  Future<List<SubmissionDetailDto>> _recentSubmissionDetails(
    Session session,
    UserProfile profile, {
    int limit = 6,
  }) async {
    final subs = await Submission.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      orderBy: (t) => t.submittedAt.desc(),
      limit: limit,
    );
    final list = <SubmissionDetailDto>[];
    for (final s in subs) {
      final c = await Challenge.db.findById(session, s.challengeId);
      final v = await AIVerificationResult.db.findFirstRow(
        session,
        where: (t) => t.submissionId.equals(s.id!),
      );
      list.add(
        SubmissionDetailDto(
          submission: s,
          challengeTitle: c?.title ?? 'Challenge',
          challengeDifficulty: c?.difficulty ?? ChallengeDifficulty.easy,
          challengeCategory: c?.categoryName ?? 'Environment',
          challengeXp: c?.xpReward ?? 50,
          userDisplayName: profile.displayName,
          userUsername: profile.username,
          verification: v,
        ),
      );
    }
    return list;
  }

  static String? _clean(String? s, int maxLen) {
    if (s == null) return null;
    final trimmed = s.trim();
    if (trimmed.isEmpty) return null;
    return trimmed.length <= maxLen ? trimmed : trimmed.substring(0, maxLen);
  }
}
