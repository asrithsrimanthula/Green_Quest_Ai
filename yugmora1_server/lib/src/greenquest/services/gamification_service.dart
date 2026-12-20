import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Output from granting XP and evaluating streaks/badges on an approved submission.
class RewardOutcome {
  final int xpAwardedNow;
  final int newTotalXp;
  final int newLevel;
  final int newStreak;
  final List<Badge> unlockedBadges;

  const RewardOutcome({
    required this.xpAwardedNow,
    required this.newTotalXp,
    required this.newLevel,
    required this.newStreak,
    required this.unlockedBadges,
  });
}

/// Authoritative server-side gamification engine.
/// Never trusts XP amounts sent from clients and guarantees idempotent rewards.
class GamificationService {
  GamificationService._();

  static const String leaderboardChannel = 'greenquest_leaderboard_updates';

  /// Canonical XP reward schedule by challenge difficulty.
  static int canonicalXpForDifficulty(ChallengeDifficulty difficulty) {
    switch (difficulty) {
      case ChallengeDifficulty.easy:
        return 50;
      case ChallengeDifficulty.medium:
        return 100;
      case ChallengeDifficulty.hard:
        return 200;
      case ChallengeDifficulty.expert:
        return 500;
    }
  }

  /// Calculates level from total XP using a smooth quadratic progression.
  /// Level 1: 0–99 XP, Level 2: 100–399 XP, Level 3: 400–899 XP, etc.
  static int levelForXp(int totalXp) {
    if (totalXp <= 0) return 1;
    return 1 + sqrt(totalXp / 100.0).floor();
  }

  /// Returns XP threshold required to reach the next level.
  static int xpThresholdForLevel(int level) {
    if (level <= 1) return 0;
    final prev = level - 1;
    return prev * prev * 100;
  }

  /// Computes progress ratio (0.0–1.0) within the current level.
  static double levelProgressRatio(int totalXp, int level) {
    final start = xpThresholdForLevel(level);
    final next = xpThresholdForLevel(level + 1);
    final span = next - start;
    if (span <= 0) return 0.0;
    return ((totalXp - start) / span).clamp(0.0, 1.0);
  }

  /// ISO-like weekly key (e.g. `2026-W51`) in UTC.
  static String weeklyPeriodKey(DateTime dt) {
    final utc = dt.toUtc();
    final dayOfYear = utc.difference(DateTime.utc(utc.year, 1, 1)).inDays + 1;
    final week = ((dayOfYear - utc.weekday + 10) / 7).floor().clamp(1, 53);
    return '${utc.year}-W${week.toString().padLeft(2, '0')}';
  }

  /// Monthly key (e.g. `2026-12`) in UTC.
  static String monthlyPeriodKey(DateTime dt) {
    final utc = dt.toUtc();
    return '${utc.year}-${utc.month.toString().padLeft(2, '0')}';
  }

  /// Safely approves [submissionId] inside a database transaction:
  /// - locks submission & profile rows
  /// - guarantees each submission can only be rewarded once (`rewardedAt` + unique `transactionKey` + unique `submissionId`)
  /// - updates daily streak, challenge completion counter, leaderboard entries, and badges
  /// - broadcasts a lightweight update event on Serverpod's message bus.
  static Future<RewardOutcome> approveAndRewardSubmission(
    Session session, {
    required int submissionId,
    required SubmissionStatus targetStatus,
    String? reviewerNote,
  }) async {
    final now = DateTime.now().toUtc();

    final outcome = await session.db.transaction((tx) async {
      final submission = await Submission.db.findById(
        session,
        submissionId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (submission == null) {
        throw GreenQuestException(
          code: 'not_found',
          message: 'Submission not found.',
        );
      }

      final profile = await UserProfile.db.findById(
        session,
        submission.userProfileId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (profile == null) {
        throw GreenQuestException(
          code: 'profile_missing',
          message: 'User profile not found for submission.',
        );
      }

      final challenge = await Challenge.db.findById(
        session,
        submission.challengeId,
        transaction: tx,
      );
      if (challenge == null) {
        throw GreenQuestException(
          code: 'challenge_missing',
          message: 'Challenge not found for submission.',
        );
      }

      // Check idempotency: never reward the same submission twice!
      final txKey = 'submission:${submission.id}';
      final existingTx = await XPTransaction.db.findFirstRow(
        session,
        where: (t) =>
            t.transactionKey.equals(txKey) |
            t.submissionId.equals(submission.id),
        transaction: tx,
      );

      if (submission.rewardedAt != null || existingTx != null) {
        await Submission.db.updateRow(
          session,
          submission.copyWith(
            status: targetStatus,
            reviewedAt: now,
            reviewerNote: reviewerNote ?? submission.reviewerNote,
          ),
          transaction: tx,
        );
        return RewardOutcome(
          xpAwardedNow: 0,
          newTotalXp: profile.totalXp,
          newLevel: profile.level,
          newStreak: profile.currentStreak,
          unlockedBadges: const [],
        );
      }

      // Authoritative server-side reward calculation.
      final rewardXp = challenge.xpReward > 0
          ? challenge.xpReward
          : canonicalXpForDifficulty(challenge.difficulty);

      // Update daily streak.
      final streakRow = await _updateStreak(
        session,
        tx: tx,
        profile: profile,
        now: now,
      );

      var totalXp = profile.totalXp + rewardXp;
      final newCompletedCount = profile.completedCount + 1;

      await XPTransaction.db.insertRow(
        session,
        XPTransaction(
          authUserId: profile.authUserId,
          userProfileId: profile.id!,
          submissionId: submission.id,
          amount: rewardXp,
          reason: 'Completed challenge: ${challenge.title}',
          transactionKey: txKey,
          createdAt: now,
        ),
        transaction: tx,
      );

      // Update challenge completion counter.
      await Challenge.db.updateRow(
        session,
        challenge.copyWith(
          completionCount: challenge.completionCount + 1,
          updatedAt: now,
        ),
        transaction: tx,
      );

      // Update submission status and reward timestamp.
      await Submission.db.updateRow(
        session,
        submission.copyWith(
          status: targetStatus,
          xpAwarded: rewardXp,
          rewardedAt: now,
          reviewedAt: now,
          reviewerNote: reviewerNote ?? submission.reviewerNote,
        ),
        transaction: tx,
      );

      // Evaluate and unlock milestone badges idempotently.
      final unlockedBadges = await _evaluateBadges(
        session,
        tx: tx,
        profile: profile,
        totalXp: totalXp,
        completedCount: newCompletedCount,
        currentStreak: streakRow.currentStreak,
        now: now,
      );

      var bonusXp = 0;
      for (final badge in unlockedBadges) {
        if (badge.xpBonus > 0) {
          final bonusKey = 'badge:${profile.id}:${badge.id}';
          final dup = await XPTransaction.db.findFirstRow(
            session,
            where: (t) => t.transactionKey.equals(bonusKey),
            transaction: tx,
          );
          if (dup == null) {
            await XPTransaction.db.insertRow(
              session,
              XPTransaction(
                authUserId: profile.authUserId,
                userProfileId: profile.id!,
                amount: badge.xpBonus,
                reason: 'Unlocked badge: ${badge.title}',
                transactionKey: bonusKey,
                createdAt: now,
              ),
              transaction: tx,
            );
            bonusXp += badge.xpBonus;
          }
        }
      }

      totalXp += bonusXp;
      final newLevel = levelForXp(totalXp);

      await UserProfile.db.updateRow(
        session,
        profile.copyWith(
          totalXp: totalXp,
          level: newLevel,
          completedCount: newCompletedCount,
          currentStreak: streakRow.currentStreak,
          longestStreak: streakRow.longestStreak,
          lastActivityDate: now,
          updatedAt: now,
        ),
        transaction: tx,
      );

      // Sync materialized leaderboard period rows.
      final deltaXp = rewardXp + bonusXp;
      await _upsertLeaderboardEntry(
        session,
        tx: tx,
        userProfileId: profile.id!,
        period: LeaderboardPeriod.allTime,
        periodKey: 'all',
        deltaXp: deltaXp,
        deltaCompleted: 1,
        now: now,
      );
      await _upsertLeaderboardEntry(
        session,
        tx: tx,
        userProfileId: profile.id!,
        period: LeaderboardPeriod.weekly,
        periodKey: weeklyPeriodKey(now),
        deltaXp: deltaXp,
        deltaCompleted: 1,
        now: now,
      );
      await _upsertLeaderboardEntry(
        session,
        tx: tx,
        userProfileId: profile.id!,
        period: LeaderboardPeriod.monthly,
        periodKey: monthlyPeriodKey(now),
        deltaXp: deltaXp,
        deltaCompleted: 1,
        now: now,
      );

      return RewardOutcome(
        xpAwardedNow: deltaXp,
        newTotalXp: totalXp,
        newLevel: newLevel,
        newStreak: streakRow.currentStreak,
        unlockedBadges: unlockedBadges,
      );
    });

    // Notify live leaderboard subscribers (Serverpod local/Redis message bus).
    try {
      await session.messages.postMessage(
        leaderboardChannel,
        TimeSeriesPointDto(label: 'refresh', count: outcome.newTotalXp),
      );
    } catch (_) {
      // Non-fatal if no stream listeners are attached.
    }

    return outcome;
  }

  static Future<UserStreak> _updateStreak(
    Session session, {
    required Transaction tx,
    required UserProfile profile,
    required DateTime now,
  }) async {
    var streak = await UserStreak.db.findFirstRow(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      transaction: tx,
    );

    final today = DateTime.utc(now.year, now.month, now.day);
    if (streak == null) {
      return UserStreak.db.insertRow(
        session,
        UserStreak(
          userProfileId: profile.id!,
          currentStreak: 1,
          longestStreak: 1,
          lastQualifiedDate: today,
          streakFreezeCount: 0,
          updatedAt: now,
        ),
        transaction: tx,
      );
    }

    final last = streak.lastQualifiedDate;
    int nextStreak;
    if (last == null) {
      nextStreak = 1;
    } else {
      final lastDay = DateTime.utc(last.year, last.month, last.day);
      final dayDiff = today.difference(lastDay).inDays;
      if (dayDiff == 0) {
        nextStreak = max(1, streak.currentStreak);
      } else if (dayDiff == 1) {
        nextStreak = streak.currentStreak + 1;
      } else if (dayDiff == 2 && streak.streakFreezeCount > 0) {
        nextStreak = streak.currentStreak + 1;
        streak = streak.copyWith(
          streakFreezeCount: streak.streakFreezeCount - 1,
        );
      } else {
        nextStreak = 1;
      }
    }

    final nextLongest = max(streak.longestStreak, nextStreak);
    return UserStreak.db.updateRow(
      session,
      streak.copyWith(
        currentStreak: nextStreak,
        longestStreak: nextLongest,
        lastQualifiedDate: today,
        updatedAt: now,
      ),
      transaction: tx,
    );
  }

  static Future<List<Badge>> _evaluateBadges(
    Session session, {
    required Transaction tx,
    required UserProfile profile,
    required int totalXp,
    required int completedCount,
    required int currentStreak,
    required DateTime now,
  }) async {
    final activeBadges = await Badge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      transaction: tx,
    );
    final existingLinks = await UserBadge.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      transaction: tx,
    );
    final ownedBadgeIds = existingLinks.map((e) => e.badgeId).toSet();

    final unlocked = <Badge>[];
    for (final badge in activeBadges) {
      if (ownedBadgeIds.contains(badge.id)) continue;
      bool qualified = false;
      switch (badge.milestoneType) {
        case 'completions':
          qualified = completedCount >= badge.threshold;
          break;
        case 'xp':
          qualified = totalXp >= badge.threshold;
          break;
        case 'streak':
          qualified = currentStreak >= badge.threshold;
          break;
        default:
          qualified = false;
      }

      if (qualified) {
        await UserBadge.db.insertRow(
          session,
          UserBadge(
            authUserId: profile.authUserId,
            userProfileId: profile.id!,
            badgeId: badge.id!,
            earnedAt: now,
          ),
          transaction: tx,
        );
        unlocked.add(badge);
      }
    }

    return unlocked;
  }

  static Future<void> _upsertLeaderboardEntry(
    Session session, {
    required Transaction tx,
    required int userProfileId,
    required LeaderboardPeriod period,
    required String periodKey,
    required int deltaXp,
    required int deltaCompleted,
    required DateTime now,
  }) async {
    final existing = await LeaderboardEntry.db.findFirstRow(
      session,
      where: (t) =>
          t.userProfileId.equals(userProfileId) &
          t.period.equals(period) &
          t.periodKey.equals(periodKey),
      transaction: tx,
    );
    if (existing == null) {
      await LeaderboardEntry.db.insertRow(
        session,
        LeaderboardEntry(
          userProfileId: userProfileId,
          period: period,
          periodKey: periodKey,
          xp: deltaXp,
          completedCount: deltaCompleted,
          updatedAt: now,
        ),
        transaction: tx,
      );
    } else {
      await LeaderboardEntry.db.updateRow(
        session,
        existing.copyWith(
          xp: existing.xp + deltaXp,
          completedCount: existing.completedCount + deltaCompleted,
          updatedAt: now,
        ),
        transaction: tx,
      );
    }
  }

  /// Computes the caller's global all-time rank based on `totalXp`.
  static Future<int> computeGlobalRank(
    Session session,
    UserProfile profile,
  ) async {
    final higherCount = await UserProfile.db.count(
      session,
      where: (t) => t.isSuspended.equals(false) & (t.totalXp > profile.totalXp),
    );
    return higherCount + 1;
  }
}
