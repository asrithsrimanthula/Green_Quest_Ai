import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Public/authenticated analytics endpoint reporting strictly verified metrics.
/// Never auto-converts XP into speculative kg of waste, carbon saved, or trees.
class AnalyticsEndpoint extends Endpoint {
  Future<AnalyticsSummaryDto> getSummary(Session session) async {
    final categories = await ChallengeCategory.db.find(
      session,
      orderBy: (t) => t.sortOrder,
    );
    final challenges = await Challenge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );
    final challengeById = {for (final c in challenges) c.id!: c};

    final allSubmissions = await Submission.db.find(session);
    final approvedSubmissions = allSubmissions
        .where((s) => s.status == SubmissionStatus.approved)
        .toList();

    final participants = await UserProfile.db.find(
      session,
      where: (t) => t.isSuspended.equals(false),
    );

    final completionRate = allSubmissions.isEmpty
        ? 0.0
        : approvedSubmissions.length / allSubmissions.length;

    // Category statistics.
    final approvedByCategory = <int, int>{};
    for (final s in approvedSubmissions) {
      final c = challengeById[s.challengeId];
      if (c != null) {
        approvedByCategory[c.categoryId] =
            (approvedByCategory[c.categoryId] ?? 0) + 1;
      }
    }
    final challengesByCategory = <int, int>{};
    for (final c in challenges) {
      challengesByCategory[c.categoryId] =
          (challengesByCategory[c.categoryId] ?? 0) + 1;
    }

    final categoryStats = categories
        .map(
          (cat) => CategoryStatDto(
            categoryName: cat.name,
            colorHex: cat.colorHex,
            approvedCount: approvedByCategory[cat.id] ?? 0,
            challengeCount: challengesByCategory[cat.id] ?? 0,
          ),
        )
        .toList();

    // Most popular challenges by approved completions.
    final popular = [...challenges]
      ..sort((a, b) => b.completionCount.compareTo(a.completionCount));

    // Weekly trend (last 6 weeks).
    final now = DateTime.now().toUtc();
    final weeklyTrend = <TimeSeriesPointDto>[];
    for (var w = 5; w >= 0; w--) {
      final end = DateTime.utc(
        now.year,
        now.month,
        now.day,
      ).subtract(Duration(days: w * 7));
      final start = end.subtract(const Duration(days: 6));
      final count = approvedSubmissions.where((s) {
        final d = (s.reviewedAt ?? s.submittedAt).toUtc();
        return !d.isBefore(start) &&
            d.isBefore(end.add(const Duration(days: 1)));
      }).length;
      weeklyTrend.add(
        TimeSeriesPointDto(
          label: '${end.month}/${end.day}',
          count: count,
        ),
      );
    }

    // Monthly trend (last 6 months).
    final monthlyTrend = <TimeSeriesPointDto>[];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    for (var m = 5; m >= 0; m--) {
      final targetDate = DateTime.utc(now.year, now.month - m, 1);
      final count = approvedSubmissions.where((s) {
        final d = (s.reviewedAt ?? s.submittedAt).toUtc();
        return d.year == targetDate.year && d.month == targetDate.month;
      }).length;
      monthlyTrend.add(
        TimeSeriesPointDto(
          label: '${months[targetDate.month - 1]} ${targetDate.year % 100}',
          count: count,
        ),
      );
    }

    // College & Community participation aggregations.
    final collegeMap = <String, _GroupAgg>{};
    final communityMap = <String, _GroupAgg>{};
    for (final p in participants) {
      final col = p.college?.trim();
      if (col != null && col.isNotEmpty) {
        final agg = collegeMap.putIfAbsent(col, () => _GroupAgg());
        agg.participants += 1;
        agg.approved += p.completedCount;
        agg.xp += p.totalXp;
      }
      final com = p.community?.trim();
      if (com != null && com.isNotEmpty) {
        final agg = communityMap.putIfAbsent(com, () => _GroupAgg());
        agg.participants += 1;
        agg.approved += p.completedCount;
        agg.xp += p.totalXp;
      }
    }

    List<CollegeStatDto> toStats(Map<String, _GroupAgg> map) {
      final list =
          map.entries
              .map(
                (e) => CollegeStatDto(
                  name: e.key,
                  participants: e.value.participants,
                  approvedCount: e.value.approved,
                  totalXp: e.value.xp,
                ),
              )
              .toList()
            ..sort((a, b) => b.approvedCount.compareTo(a.approvedCount));
      return list.take(10).toList();
    }

    return AnalyticsSummaryDto(
      totalApprovedActivities: approvedSubmissions.length,
      totalParticipatingUsers: participants.length,
      totalSubmissions: allSubmissions.length,
      totalChallenges: challenges.length,
      overallCompletionRate: completionRate,
      categoryStats: categoryStats,
      popularChallenges: popular.take(6).toList(),
      weeklyTrend: weeklyTrend,
      monthlyTrend: monthlyTrend,
      collegeStats: toStats(collegeMap),
      communityStats: toStats(communityMap),
      methodologyNote:
          'All figures reflect directly recorded, approved platform submissions stored in PostgreSQL. '
          'GreenQuest AI does not convert XP points into unverified carbon, waste weight, or tree-count estimates.',
    );
  }
}

class _GroupAgg {
  int participants = 0;
  int approved = 0;
  int xp = 0;
}
