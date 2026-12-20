import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/gamification_service.dart';
import '../services/profile_service.dart';

/// Secure administrator endpoints. Every action verifies `profile.isAdmin`
/// on the server and records an immutable [AdminReview] audit trail entry.
class AdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AdminOverviewDto> getOverview(Session session) async {
    await ProfileService.requireAdmin(session);

    final totalUsers = await UserProfile.db.count(session);
    final totalChallenges = await Challenge.db.count(session);
    final pendingReviewCount = await Submission.db.count(
      session,
      where: (t) =>
          t.status.equals(SubmissionStatus.pending) |
          t.status.equals(SubmissionStatus.needsManualReview),
    );
    final flaggedCount = await Submission.db.count(
      session,
      where: (t) =>
          t.isFlaggedDuplicate.equals(true) | t.isFlaggedSimilar.equals(true),
    );
    final approvedCount = await Submission.db.count(
      session,
      where: (t) => t.status.equals(SubmissionStatus.approved),
    );
    final rejectedCount = await Submission.db.count(
      session,
      where: (t) => t.status.equals(SubmissionStatus.rejected),
    );
    final recentReviews = await AdminReview.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 25,
    );

    return AdminOverviewDto(
      totalUsers: totalUsers,
      totalChallenges: totalChallenges,
      pendingReviewCount: pendingReviewCount,
      flaggedCount: flaggedCount,
      approvedCount: approvedCount,
      rejectedCount: rejectedCount,
      recentReviews: recentReviews,
    );
  }

  Future<List<SubmissionDetailDto>> listSubmissions(
    Session session, {
    SubmissionStatus? statusFilter,
    bool flaggedOnly = false,
    int limit = 100,
  }) async {
    await ProfileService.requireAdmin(session);

    final subs = await Submission.db.find(
      session,
      orderBy: (t) => t.submittedAt.desc(),
      limit: limit.clamp(1, 200),
    );

    final out = <SubmissionDetailDto>[];
    for (final s in subs) {
      if (statusFilter != null && s.status != statusFilter) continue;
      if (flaggedOnly && !s.isFlaggedDuplicate && !s.isFlaggedSimilar) continue;

      final c = await Challenge.db.findById(session, s.challengeId);
      final u = await UserProfile.db.findById(session, s.userProfileId);
      final v = await AIVerificationResult.db.findFirstRow(
        session,
        where: (t) => t.submissionId.equals(s.id!),
      );
      out.add(
        SubmissionDetailDto(
          submission: s,
          challengeTitle: c?.title ?? 'Challenge',
          challengeDifficulty: c?.difficulty ?? ChallengeDifficulty.easy,
          challengeCategory: c?.categoryName ?? 'Environment',
          challengeXp: c?.xpReward ?? 50,
          userDisplayName: u?.displayName ?? 'User',
          userUsername: u?.username ?? 'unknown',
          verification: v,
        ),
      );
    }
    return out;
  }

  Future<SubmissionResultDto> reviewSubmission(
    Session session, {
    required int submissionId,
    required bool approve,
    required String reason,
  }) async {
    final admin = await ProfileService.requireAdmin(session);
    final cleanReason = reason.trim();
    if (cleanReason.isEmpty) {
      throw GreenQuestException(
        code: 'reason_required',
        message: 'Please provide a moderation reason for the audit log.',
      );
    }

    final existing = await Submission.db.findById(session, submissionId);
    if (existing == null) {
      throw GreenQuestException(
        code: 'not_found',
        message: 'Submission not found.',
      );
    }

    final prevStatus = existing.status.name;
    final now = DateTime.now().toUtc();

    if (approve) {
      final reward = await GamificationService.approveAndRewardSubmission(
        session,
        submissionId: submissionId,
        targetStatus: SubmissionStatus.approved,
        reviewerNote: cleanReason,
      );
      await _recordAudit(
        session,
        admin: admin,
        action: AdminActionType.approveSubmission,
        targetType: 'submission',
        targetId: submissionId.toString(),
        reason: cleanReason,
        previousValue: prevStatus,
        newValue: SubmissionStatus.approved.name,
      );
      final updated = await Submission.db.findById(session, submissionId);
      final verification = await AIVerificationResult.db.findFirstRow(
        session,
        where: (t) => t.submissionId.equals(submissionId),
      );
      return SubmissionResultDto(
        submission: updated ?? existing,
        verification: verification,
        xpAwardedNow: reward.xpAwardedNow,
        newTotalXp: reward.newTotalXp,
        newLevel: reward.newLevel,
        newStreak: reward.newStreak,
        unlockedBadges: reward.unlockedBadges,
        message: reward.xpAwardedNow > 0
            ? 'Approved and awarded +${reward.xpAwardedNow} XP.'
            : 'Approved (XP was already rewarded previously).',
      );
    } else {
      final updated = await Submission.db.updateRow(
        session,
        existing.copyWith(
          status: SubmissionStatus.rejected,
          reviewedAt: now,
          reviewerNote: cleanReason,
        ),
      );
      await _recordAudit(
        session,
        admin: admin,
        action: AdminActionType.rejectSubmission,
        targetType: 'submission',
        targetId: submissionId.toString(),
        reason: cleanReason,
        previousValue: prevStatus,
        newValue: SubmissionStatus.rejected.name,
      );
      final verification = await AIVerificationResult.db.findFirstRow(
        session,
        where: (t) => t.submissionId.equals(submissionId),
      );
      final user = await UserProfile.db.findById(
        session,
        existing.userProfileId,
      );
      return SubmissionResultDto(
        submission: updated,
        verification: verification,
        xpAwardedNow: 0,
        newTotalXp: user?.totalXp ?? 0,
        newLevel: user?.level ?? 1,
        newStreak: user?.currentStreak ?? 0,
        unlockedBadges: const [],
        message: 'Submission rejected and recorded in audit trail.',
      );
    }
  }

  Future<List<UserProfile>> listUsers(
    Session session, {
    String? search,
    int limit = 100,
  }) async {
    await ProfileService.requireAdmin(session);
    final users = await UserProfile.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: limit.clamp(1, 200),
    );
    final q = search?.trim().toLowerCase() ?? '';
    if (q.isEmpty) return users;
    return users
        .where(
          (u) =>
              u.displayName.toLowerCase().contains(q) ||
              u.username.toLowerCase().contains(q) ||
              (u.college?.toLowerCase().contains(q) ?? false),
        )
        .toList();
  }

  Future<UserProfile> setUserAdmin(
    Session session, {
    required int userProfileId,
    required bool isAdmin,
    required String reason,
  }) async {
    final admin = await ProfileService.requireAdmin(session);
    final target = await UserProfile.db.findById(session, userProfileId);
    if (target == null) {
      throw GreenQuestException(code: 'not_found', message: 'User not found.');
    }
    final updated = await UserProfile.db.updateRow(
      session,
      target.copyWith(isAdmin: isAdmin, updatedAt: DateTime.now().toUtc()),
    );
    await _recordAudit(
      session,
      admin: admin,
      action: AdminActionType.updateUserRole,
      targetType: 'user',
      targetId: userProfileId.toString(),
      reason: reason.trim().isEmpty ? 'Role updated by admin' : reason.trim(),
      previousValue: 'isAdmin=${target.isAdmin}',
      newValue: 'isAdmin=$isAdmin',
    );
    return updated;
  }

  Future<UserProfile> setUserSuspended(
    Session session, {
    required int userProfileId,
    required bool isSuspended,
    required String reason,
  }) async {
    final admin = await ProfileService.requireAdmin(session);
    final target = await UserProfile.db.findById(session, userProfileId);
    if (target == null) {
      throw GreenQuestException(code: 'not_found', message: 'User not found.');
    }
    if (target.id == admin.id && isSuspended) {
      throw GreenQuestException(
        code: 'cannot_suspend_self',
        message: 'You cannot suspend your own administrator account.',
      );
    }
    final updated = await UserProfile.db.updateRow(
      session,
      target.copyWith(
        isSuspended: isSuspended,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    await _recordAudit(
      session,
      admin: admin,
      action: isSuspended
          ? AdminActionType.suspendUser
          : AdminActionType.reinstateUser,
      targetType: 'user',
      targetId: userProfileId.toString(),
      reason: reason.trim().isEmpty ? 'Status updated by admin' : reason.trim(),
      previousValue: 'isSuspended=${target.isSuspended}',
      newValue: 'isSuspended=$isSuspended',
    );
    return updated;
  }

  Future<Challenge> saveChallenge(
    Session session, {
    int? challengeId,
    required String title,
    required int categoryId,
    required String description,
    required String instructions,
    required String objective,
    required ChallengeDifficulty difficulty,
    required int xpReward,
    required int estimatedMinutes,
    required String requiredEvidence,
    required String guidelines,
    required String verificationKeywords,
    ChallengeFrequency frequency = ChallengeFrequency.standard,
    bool isFeatured = false,
    bool isActive = true,
  }) async {
    final admin = await ProfileService.requireAdmin(session);
    final category = await ChallengeCategory.db.findById(session, categoryId);
    if (category == null) {
      throw GreenQuestException(
        code: 'invalid_category',
        message: 'Selected category does not exist.',
      );
    }
    if (title.trim().length < 4) {
      throw GreenQuestException(
        code: 'invalid_title',
        message: 'Challenge title must be at least 4 characters.',
      );
    }
    final safeXp = xpReward.clamp(10, 2000);
    final safeMinutes = estimatedMinutes.clamp(5, 1440);
    final now = DateTime.now().toUtc();

    if (challengeId == null) {
      final slug = _slugify(title);
      final created = await Challenge.db.insertRow(
        session,
        Challenge(
          slug: slug,
          title: title.trim(),
          categoryId: category.id!,
          categoryName: category.name,
          description: description.trim(),
          instructions: instructions.trim(),
          objective: objective.trim(),
          difficulty: difficulty,
          xpReward: safeXp,
          estimatedMinutes: safeMinutes,
          requiredEvidence: requiredEvidence.trim(),
          guidelines: guidelines.trim(),
          frequency: frequency,
          verificationKeywords: verificationKeywords.trim(),
          isActive: isActive,
          isFeatured: isFeatured,
          completionCount: 0,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await _recordAudit(
        session,
        admin: admin,
        action: AdminActionType.createChallenge,
        targetType: 'challenge',
        targetId: created.id.toString(),
        reason: 'Created challenge "${created.title}"',
        newValue: '$safeXp XP (${difficulty.name})',
      );
      return created;
    } else {
      final existing = await Challenge.db.findById(session, challengeId);
      if (existing == null) {
        throw GreenQuestException(
          code: 'not_found',
          message: 'Challenge not found.',
        );
      }
      final updated = await Challenge.db.updateRow(
        session,
        existing.copyWith(
          title: title.trim(),
          categoryId: category.id!,
          categoryName: category.name,
          description: description.trim(),
          instructions: instructions.trim(),
          objective: objective.trim(),
          difficulty: difficulty,
          xpReward: safeXp,
          estimatedMinutes: safeMinutes,
          requiredEvidence: requiredEvidence.trim(),
          guidelines: guidelines.trim(),
          frequency: frequency,
          verificationKeywords: verificationKeywords.trim(),
          isActive: isActive,
          isFeatured: isFeatured,
          updatedAt: now,
        ),
      );
      await _recordAudit(
        session,
        admin: admin,
        action: AdminActionType.updateChallenge,
        targetType: 'challenge',
        targetId: updated.id.toString(),
        reason: 'Updated challenge "${updated.title}"',
        previousValue: '${existing.xpReward} XP (${existing.difficulty.name})',
        newValue: '$safeXp XP (${difficulty.name})',
      );
      return updated;
    }
  }

  Future<bool> deleteChallenge(
    Session session, {
    required int challengeId,
    required String reason,
  }) async {
    final admin = await ProfileService.requireAdmin(session);
    final existing = await Challenge.db.findById(session, challengeId);
    if (existing == null) return false;

    final refCount = await Submission.db.count(
      session,
      where: (t) => t.challengeId.equals(challengeId),
    );
    if (refCount > 0) {
      await Challenge.db.updateRow(
        session,
        existing.copyWith(isActive: false, updatedAt: DateTime.now().toUtc()),
      );
    } else {
      await Challenge.db.deleteRow(session, existing);
    }
    await _recordAudit(
      session,
      admin: admin,
      action: AdminActionType.deleteChallenge,
      targetType: 'challenge',
      targetId: challengeId.toString(),
      reason: reason.trim().isEmpty ? 'Removed challenge' : reason.trim(),
      previousValue: existing.title,
      newValue: refCount > 0 ? 'deactivated' : 'deleted',
    );
    return true;
  }

  Future<List<Badge>> listBadges(Session session) async {
    await ProfileService.requireAdmin(session);
    return Badge.db.find(session, orderBy: (t) => t.threshold);
  }

  Future<Badge> createBadge(
    Session session, {
    required String code,
    required String title,
    required String description,
    required String iconName,
    required String colorHex,
    required String milestoneType,
    required int threshold,
    required int xpBonus,
  }) async {
    final admin = await ProfileService.requireAdmin(session);
    final created = await Badge.db.insertRow(
      session,
      Badge(
        code: _slugify(code),
        title: title.trim(),
        description: description.trim(),
        iconName: iconName.trim(),
        colorHex: colorHex.trim(),
        milestoneType: milestoneType.trim(),
        threshold: threshold.clamp(1, 1000000),
        xpBonus: xpBonus.clamp(0, 1000),
        isActive: true,
      ),
    );
    await _recordAudit(
      session,
      admin: admin,
      action: AdminActionType.createBadge,
      targetType: 'badge',
      targetId: created.id.toString(),
      reason: 'Created badge "${created.title}"',
      newValue: '$milestoneType >= $threshold (+$xpBonus XP)',
    );
    return created;
  }

  Future<void> _recordAudit(
    Session session, {
    required UserProfile admin,
    required AdminActionType action,
    required String targetType,
    required String targetId,
    required String reason,
    String? previousValue,
    String? newValue,
  }) async {
    await AdminReview.db.insertRow(
      session,
      AdminReview(
        adminAuthUserId: admin.authUserId,
        adminDisplayName: admin.displayName,
        actionType: action,
        targetType: targetType,
        targetId: targetId,
        reason: reason,
        previousValue: previousValue,
        newValue: newValue,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  static String _slugify(String input) {
    final base = input
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    final suffix = DateTime.now().millisecondsSinceEpoch % 10000;
    return '${base.isEmpty ? 'item' : base}-$suffix';
  }
}
