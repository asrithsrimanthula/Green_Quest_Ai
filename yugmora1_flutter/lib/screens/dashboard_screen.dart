// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_motion.dart';
import '../widgets/gq_widgets.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onOpenLeaderboard;
  final VoidCallback onOpenChallenges;
  final VoidCallback onOpenUploadPortal;
  final VoidCallback onOpenProfile;
  final void Function(ChallengeWithStatusDto challenge) onSelectChallenge;

  const DashboardScreen({
    super.key,
    required this.onOpenLeaderboard,
    required this.onOpenChallenges,
    required this.onOpenUploadPortal,
    required this.onOpenProfile,
    required this.onSelectChallenge,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardSummaryDto? _data;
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
      final res = await client.gamification.getDashboard();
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
    if (_loading) {
      return const GqPageSkeleton(cardCount: 4);
    }
    if (_error != null || _data == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: EmptyStateView(
            icon: Icons.error_outline_rounded,
            title: 'Could not load dashboard',
            description: _error ?? 'Unexpected error loading your progress.',
            action: ElevatedButton(
              onPressed: _load,
              child: const Text('Retry'),
            ),
          ),
        ),
      );
    }

    final d = _data!;
    final p = d.profile;
    final earnedBadges = d.earnedBadges.where((b) => b.earned).toList();
    final isWide = MediaQuery.sizeOf(context).width >= 960;

    return RefreshIndicator(
      onRefresh: _load,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1220),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GqPageEntrance(child: _buildWelcomeBanner(p, d)),
                const SizedBox(height: 22),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 900
                        ? 4
                        : constraints.maxWidth >= 520
                        ? 2
                        : 1;
                    final w = (constraints.maxWidth - (cols - 1) * 16) / cols;
                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        SizedBox(
                          width: w,
                          child: GqStaggeredItem(
                            index: 0,
                            child: StatKpiCard(
                              label: 'Total XP',
                              value: '${p.totalXp}',
                              icon: Icons.bolt_rounded,
                              accent: GqColors.emerald,
                              subtext: 'Lvl ${p.level}',
                            ),
                          ),
                        ),
                        SizedBox(
                          width: w,
                          child: GqStaggeredItem(
                            index: 1,
                            child: StatKpiCard(
                              label: 'Current Streak',
                              value: '${p.currentStreak}d',
                              icon: Icons.local_fire_department_rounded,
                              accent: GqColors.orange,
                              subtext: 'Best ${p.longestStreak}d',
                            ),
                          ),
                        ),
                        SizedBox(
                          width: w,
                          child: GqStaggeredItem(
                            index: 2,
                            child: StatKpiCard(
                              label: 'Completed',
                              value: '${p.completedCount}',
                              icon: Icons.check_circle_rounded,
                              accent: GqColors.forestMid,
                              subtext: '${d.pendingCount} pending',
                            ),
                          ),
                        ),
                        SizedBox(
                          width: w,
                          child: GqStaggeredItem(
                            index: 3,
                            child: StatKpiCard(
                              label: 'Global Rank',
                              value: '#${d.currentRank}',
                              icon: Icons.emoji_events_rounded,
                              accent: GqColors.amber,
                              subtext: '${earnedBadges.length} badges',
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 7, child: _buildLeftColumn(d)),
                      const SizedBox(width: 22),
                      Expanded(
                        flex: 5,
                        child: _buildRightColumn(d, p, earnedBadges),
                      ),
                    ],
                  )
                else ...[
                  _buildRightColumn(d, p, earnedBadges),
                  const SizedBox(height: 22),
                  _buildLeftColumn(d),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeBanner(UserProfile p, DashboardSummaryDto d) {
    return GqAnimatedGradientHeader(
      padding: const EdgeInsets.all(26),
      borderRadius: BorderRadius.circular(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 12,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  UserAvatar(
                    displayName: p.displayName,
                    avatarUrl: p.avatarUrl,
                    size: 52,
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back, ${p.displayName}!',
                        style: GqTheme.display(
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '@${p.username}${p.college != null && p.college!.isNotEmpty ? ' • ${p.college}' : ''} • Level ${p.level}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.78),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Wrap(
                spacing: 10,
                children: [
                  ElevatedButton.icon(
                    onPressed: widget.onOpenUploadPortal,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: GqColors.sproutLime,
                      foregroundColor: GqColors.forestDeep,
                    ),
                    icon: const Icon(Icons.cloud_upload_rounded, size: 17),
                    label: const Text('Upload Evidence'),
                  ),
                  OutlinedButton.icon(
                    onPressed: widget.onOpenProfile,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.white.withValues(alpha: 0.14),
                      side: BorderSide(
                        color: Colors.white.withValues(alpha: 0.42),
                      ),
                    ),
                    icon: const Icon(Icons.person_rounded, size: 17),
                    label: const Text('Profile'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                'Level ${p.level} Progress',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '${p.totalXp} / ${d.xpForNextLevel} XP to Level ${p.level + 1}',
                style: GqTheme.mono(
                  fontSize: 12,
                  color: GqColors.sproutLime,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GqAnimatedProgressBar(
            value: d.levelProgressRatio,
            height: 11,
            trackColor: Colors.white.withValues(alpha: 0.16),
            gradientColors: const [
              GqColors.emeraldBright,
              GqColors.sproutLime,
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLeftColumn(DashboardSummaryDto d) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GqSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Recommended Challenges',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: widget.onOpenChallenges,
                    child: const Text('Explore All'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (d.recommendedChallenges.isEmpty)
                const Text(
                  'You completed every active challenge! Check back soon.',
                )
              else
                for (final item in d.recommendedChallenges) ...[
                  _CompactChallengeTile(
                    item: item,
                    onTap: () => widget.onSelectChallenge(item),
                  ),
                  const SizedBox(height: 10),
                ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        if (d.weeklyChallenges.isNotEmpty) ...[
          GqSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_rounded,
                      color: GqColors.emerald,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Weekly Challenges',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final item in d.weeklyChallenges) ...[
                  _CompactChallengeTile(
                    item: item,
                    onTap: () => widget.onSelectChallenge(item),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
        GqSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recent Activity History',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              if (d.recentSubmissions.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    'No submissions yet. Pick a challenge and upload your first real-world activity photograph!',
                  ),
                )
              else
                for (final sub in d.recentSubmissions) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: GqColors.paper,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: GqColors.border),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sub.challengeTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5,
                                  color: GqColors.ink,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${sub.challengeCategory} • ${friendlyDate(sub.submission.submittedAt)}',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: GqColors.inkSubtle,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusChip(status: sub.submission.status),
                      ],
                    ),
                  ),
                ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRightColumn(
    DashboardSummaryDto d,
    UserProfile p,
    List<BadgeProgressDto> earnedBadges,
  ) {
    return Column(
      children: [
        // Prominent Leaderboard Preview immediately after login
        GqSurfaceCard(
          enableSheen: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.emoji_events_rounded,
                    color: GqColors.amber,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Leaderboard Preview',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Your current global standing: #${d.currentRank} (${p.totalXp} XP)',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: GqColors.emerald,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              for (final row in d.leaderboardPreview)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: row.isCurrentUser
                        ? GqColors.mintWash
                        : GqColors.paper,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: row.isCurrentUser
                          ? GqColors.emerald.withValues(alpha: 0.45)
                          : GqColors.border,
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 28,
                        child: Text(
                          '#${row.rank}',
                          style: GqTheme.mono(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: row.rank <= 3
                                ? GqColors.amber
                                : GqColors.inkMuted,
                          ),
                        ),
                      ),
                      UserAvatar(
                        displayName: row.displayName,
                        avatarUrl: row.avatarUrl,
                        size: 30,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          row.isCurrentUser
                              ? '${row.displayName} (You)'
                              : row.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: GqColors.ink,
                          ),
                        ),
                      ),
                      XpPill(xp: row.xp),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: widget.onOpenLeaderboard,
                  icon: const Icon(Icons.leaderboard_rounded, size: 17),
                  label: const Text('View Full Leaderboard'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GqSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Earned Badges',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  Text(
                    '${earnedBadges.length}/${d.earnedBadges.length}',
                    style: GqTheme.mono(
                      fontSize: 12,
                      color: GqColors.emerald,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (earnedBadges.isEmpty)
                const Text(
                  'Complete your first approved challenge to unlock the "First Green Step" badge!',
                  style: TextStyle(fontSize: 13, color: GqColors.inkMuted),
                )
              else
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final b in earnedBadges)
                      GqGlowHighlight(
                        glowColor: GqColors.fromHex(b.badge.colorHex),
                        borderRadius: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: GqColors.fromHex(
                              b.badge.colorHex,
                            ).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: GqColors.fromHex(
                                b.badge.colorHex,
                              ).withValues(alpha: 0.35),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                GqColors.iconFromName(b.badge.iconName),
                                size: 16,
                                color: GqColors.fromHex(b.badge.colorHex),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                b.badge.title,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: GqColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GqSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recent XP Ledger',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              if (d.recentTransactions.isEmpty)
                const Text(
                  'XP transactions are recorded securely after each approved submission.',
                  style: TextStyle(fontSize: 13, color: GqColors.inkMuted),
                )
              else
                for (final tx in d.recentTransactions.take(5))
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tx.reason,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: GqColors.ink,
                                ),
                              ),
                              Text(
                                friendlyDate(tx.createdAt),
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: GqColors.inkSubtle,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '+${tx.amount} XP',
                          style: GqTheme.mono(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: GqColors.emerald,
                          ),
                        ),
                      ],
                    ),
                  ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CompactChallengeTile extends StatelessWidget {
  final ChallengeWithStatusDto item;
  final VoidCallback onTap;

  const _CompactChallengeTile({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = item.challenge;
    return GqSurfaceCard(
      onTap: onTap,
      color: GqColors.paper,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: GqColors.forestDeep,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    DifficultyChip(difficulty: c.difficulty),
                    Text(
                      '${c.categoryName} • ~${c.estimatedMinutes} min',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: GqColors.inkSubtle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          XpPill(xp: c.xpReward),
        ],
      ),
    );
  }
}
