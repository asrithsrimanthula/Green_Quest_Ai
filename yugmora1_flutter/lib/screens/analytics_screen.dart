import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_motion.dart';
import '../widgets/gq_widgets.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  AnalyticsSummaryDto? _data;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await client.analytics.getSummary();
      if (!mounted) return;
      setState(() {
        _data = res;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const GqPageSkeleton(cardCount: 4);
    if (_error != null || _data == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: EmptyStateView(
            icon: Icons.bar_chart_rounded,
            title: 'Analytics unavailable',
            description: _error ?? 'Unexpected error.',
            action: ElevatedButton(
              onPressed: _load,
              child: const Text('Retry'),
            ),
          ),
        ),
      );
    }

    final a = _data!;
    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final maxCat = a.categoryStats.isEmpty
        ? 1
        : math.max(
            1,
            a.categoryStats.map((e) => e.approvedCount).reduce(math.max),
          );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                eyebrow: 'Verified Impact Analytics',
                title: 'Real Participation & Activity Trends',
                subtitle:
                    'Transparent metrics derived strictly from approved PostgreSQL submission records.',
                trailing: IconButton(
                  onPressed: _load,
                  tooltip: 'Refresh analytics',
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: GqColors.mintWash,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: GqColors.mintBorder),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.verified_outlined,
                      color: GqColors.emerald,
                      size: 19,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        a.methodologyNote,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: GqColors.forestMid,
                          height: 1.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, c) {
                  final cols = c.maxWidth >= 820 ? 4 : 2;
                  final w = (c.maxWidth - (cols - 1) * 16) / cols;
                  return Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Approved Activities',
                          value: '${a.totalApprovedActivities}',
                          icon: Icons.check_circle_rounded,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Participating Users',
                          value: '${a.totalParticipatingUsers}',
                          icon: Icons.people_rounded,
                          accent: GqColors.sky,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Approval Rate',
                          value:
                              '${(a.overallCompletionRate * 100).toStringAsFixed(0)}%',
                          icon: Icons.trending_up_rounded,
                          accent: GqColors.amber,
                          subtext: '${a.totalSubmissions} total',
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Active Challenges',
                          value: '${a.totalChallenges}',
                          icon: Icons.eco_rounded,
                          accent: GqColors.forestMid,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 22),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: GqSurfaceCard(
                        enableSheen: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Weekly Approved Trend (6 Weeks)',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 18),
                            SimpleBarChart(
                              points: a.weeklyTrend,
                              barColor: GqColors.emerald,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: GqSurfaceCard(
                        enableSheen: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Monthly Approved Trend (6 Months)',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 18),
                            SimpleBarChart(
                              points: a.monthlyTrend,
                              barColor: GqColors.forestMid,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              else ...[
                GqSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Weekly Approved Trend',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      SimpleBarChart(points: a.weeklyTrend),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                GqSurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Monthly Approved Trend',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      SimpleBarChart(
                        points: a.monthlyTrend,
                        barColor: GqColors.forestMid,
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 22),
              GqSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Participation by Category',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 14),
                    for (final cat in a.categoryStats) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    cat.categoryName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                      color: GqColors.ink,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${cat.approvedCount} approved • ${cat.challengeCount} quests',
                                  style: GqTheme.mono(
                                    fontSize: 11.5,
                                    color: GqColors.inkSubtle,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            GqAnimatedProgressBar(
                              value: cat.approvedCount == 0
                                  ? 0.02
                                  : cat.approvedCount / maxCat,
                              height: 9,
                              gradientColors: [
                                GqColors.fromHex(cat.colorHex).withValues(
                                  alpha: 0.72,
                                ),
                                GqColors.fromHex(cat.colorHex),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 22),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _GroupTableCard(
                        title: 'College Participation',
                        rows: a.collegeStats,
                        emptyText:
                            'No colleges listed yet. Users can add their college in Profile Settings.',
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _GroupTableCard(
                        title: 'Community Participation',
                        rows: a.communityStats,
                        emptyText:
                            'No communities listed yet. Users can add their neighborhood in Profile Settings.',
                      ),
                    ),
                  ],
                )
              else ...[
                _GroupTableCard(
                  title: 'College Participation',
                  rows: a.collegeStats,
                  emptyText: 'No colleges listed yet.',
                ),
                const SizedBox(height: 18),
                _GroupTableCard(
                  title: 'Community Participation',
                  rows: a.communityStats,
                  emptyText: 'No communities listed yet.',
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GroupTableCard extends StatelessWidget {
  final String title;
  final List<CollegeStatDto> rows;
  final String emptyText;

  const _GroupTableCard({
    required this.title,
    required this.rows,
    required this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    return GqSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          if (rows.isEmpty)
            Text(emptyText, style: const TextStyle(color: GqColors.inkMuted))
          else
            for (final r in rows)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: GqColors.border)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        r.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: GqColors.forestDeep,
                        ),
                      ),
                    ),
                    Text(
                      '${r.participants} users • ${r.approvedCount} done',
                      style: const TextStyle(
                        fontSize: 12,
                        color: GqColors.inkSubtle,
                      ),
                    ),
                    const SizedBox(width: 10),
                    XpPill(xp: r.totalXp),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}
