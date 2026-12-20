// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_widgets.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback onSignOut;
  final VoidCallback onProfileUpdated;

  const ProfileScreen({
    super.key,
    required this.onSignOut,
    required this.onProfileUpdated,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ProfileOverviewDto? _overview;
  List<SubmissionDetailDto> _submissions = [];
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
      final results = await Future.wait([
        client.gamification.getProfile(),
        client.submission.mySubmissions(limit: 50),
      ]);
      if (!mounted) return;
      setState(() {
        _overview = results[0] as ProfileOverviewDto;
        _submissions = results[1] as List<SubmissionDetailDto>;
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

  void _openEditDialog(UserProfile profile) {
    final nameCtrl = TextEditingController(text: profile.displayName);
    final bioCtrl = TextEditingController(text: profile.bio ?? '');
    final collegeCtrl = TextEditingController(text: profile.college ?? '');
    final communityCtrl = TextEditingController(text: profile.community ?? '');
    var publicAchievements = profile.publicAchievementsOptIn;
    var publicProfile = profile.publicProfileOptIn;

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Edit Profile & Privacy'),
          content: SingleChildScrollView(
            child: SizedBox(
              width: 440,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Display Name',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: bioCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Short Bio'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: collegeCtrl,
                    decoration: const InputDecoration(
                      labelText: 'College / University',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: communityCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Neighborhood / Community',
                    ),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    value: publicProfile,
                    onChanged: (v) => setModalState(() => publicProfile = v),
                    title: const Text(
                      'Appear on public leaderboards',
                      style: TextStyle(fontSize: 13.5),
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                  SwitchListTile(
                    value: publicAchievements,
                    onChanged: (v) =>
                        setModalState(() => publicAchievements = v),
                    title: const Text(
                      'Allow consented achievements on landing showcase',
                      style: TextStyle(fontSize: 13.5),
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  await client.gamification.updateProfile(
                    displayName: nameCtrl.text,
                    bio: bioCtrl.text,
                    college: collegeCtrl.text,
                    community: communityCtrl.text,
                    publicAchievementsOptIn: publicAchievements,
                    publicProfileOptIn: publicProfile,
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop();
                  widget.onProfileUpdated();
                  _load();
                } catch (e) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$e'),
                      backgroundColor: GqColors.danger,
                    ),
                  );
                }
              },
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null || _overview == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: EmptyStateView(
            icon: Icons.error_outline_rounded,
            title: 'Could not load profile',
            description: _error ?? 'Unexpected error.',
            action: ElevatedButton(
              onPressed: _load,
              child: const Text('Retry'),
            ),
          ),
        ),
      );
    }

    final o = _overview!;
    final p = o.profile;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header
              GqSurfaceCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 18,
                      runSpacing: 14,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            UserAvatar(displayName: p.displayName, size: 68),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      p.displayName,
                                      style: GqTheme.display(
                                        fontSize: 24,
                                        color: GqColors.forestDeep,
                                      ),
                                    ),
                                    if (p.isAdmin) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: GqColors.purpleBg,
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                        ),
                                        child: const Text(
                                          'ADMIN',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w800,
                                            color: GqColors.purple,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                Text(
                                  '@${p.username}${p.college != null ? ' • ${p.college}' : ''}${p.community != null ? ' • ${p.community}' : ''}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: GqColors.inkMuted,
                                  ),
                                ),
                                if (p.bio != null && p.bio!.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    p.bio!,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: GqColors.inkSubtle,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 10,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => _openEditDialog(p),
                              icon: const Icon(Icons.edit_rounded, size: 17),
                              label: const Text('Edit & Privacy'),
                            ),
                            OutlinedButton.icon(
                              onPressed: widget.onSignOut,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: GqColors.danger,
                              ),
                              icon: const Icon(Icons.logout_rounded, size: 17),
                              label: const Text('Sign Out'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Text(
                          'Level ${p.level} • Rank #${o.currentRank}',
                          style: GqTheme.mono(
                            fontSize: 12.5,
                            color: GqColors.forestDeep,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${p.totalXp} / ${o.xpForNextLevel} XP',
                          style: GqTheme.mono(
                            fontSize: 12,
                            color: GqColors.emerald,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: o.levelProgressRatio,
                        minHeight: 9,
                        backgroundColor: GqColors.surfaceAlt,
                        valueColor: const AlwaysStoppedAnimation(
                          GqColors.emerald,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              LayoutBuilder(
                builder: (context, c) {
                  final cols = c.maxWidth >= 760 ? 4 : 2;
                  final w = (c.maxWidth - (cols - 1) * 14) / cols;
                  return Wrap(
                    spacing: 14,
                    runSpacing: 14,
                    children: [
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Total XP',
                          value: '${p.totalXp}',
                          icon: Icons.bolt_rounded,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Completed',
                          value: '${p.completedCount}',
                          icon: Icons.check_circle_rounded,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Streak',
                          value: '${p.currentStreak}d',
                          icon: Icons.local_fire_department_rounded,
                          accent: GqColors.orange,
                          subtext: 'Best ${p.longestStreak}d',
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Friends',
                          value: '${o.friendCount}',
                          icon: Icons.group_rounded,
                          accent: GqColors.sky,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              // Badges progress
              GqSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Achievements & Badges',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 14),
                    LayoutBuilder(
                      builder: (context, c) {
                        final cols = c.maxWidth >= 820
                            ? 4
                            : c.maxWidth >= 500
                            ? 2
                            : 1;
                        final w = (c.maxWidth - (cols - 1) * 12) / cols;
                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            for (final bp in o.badges)
                              SizedBox(
                                width: w,
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: bp.earned
                                        ? GqColors.fromHex(
                                            bp.badge.colorHex,
                                          ).withValues(alpha: 0.08)
                                        : GqColors.paper,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: bp.earned
                                          ? GqColors.fromHex(
                                              bp.badge.colorHex,
                                            ).withValues(alpha: 0.4)
                                          : GqColors.border,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            GqColors.iconFromName(
                                              bp.badge.iconName,
                                            ),
                                            color: bp.earned
                                                ? GqColors.fromHex(
                                                    bp.badge.colorHex,
                                                  )
                                                : GqColors.inkSubtle,
                                            size: 22,
                                          ),
                                          const Spacer(),
                                          if (bp.earned)
                                            const Icon(
                                              Icons.verified_rounded,
                                              size: 16,
                                              color: GqColors.emerald,
                                            )
                                          else
                                            Text(
                                              '${bp.currentValue}/${bp.targetValue}',
                                              style: GqTheme.mono(
                                                fontSize: 10.5,
                                                color: GqColors.inkSubtle,
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        bp.badge.title,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13.5,
                                          color: bp.earned
                                              ? GqColors.forestDeep
                                              : GqColors.inkMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        bp.badge.description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: GqColors.inkSubtle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              // Submissions & AI Verification History
              GqSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Submission History & AI Verification Results',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 14),
                    if (_submissions.isEmpty)
                      const Text(
                        'No submissions yet. Complete a challenge from the Challenge Explorer to see your photo verification history here.',
                      )
                    else
                      for (final sd in _submissions) ...[
                        Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: GqColors.paper,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: GqColors.border),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 92,
                                child: PrivateEvidenceImage(
                                  submissionId: sd.submission.id!,
                                  fallbackCategory: sd.challengeCategory,
                                  fallbackIcon: 'eco',
                                  height: 76,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          sd.challengeTitle,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                            color: GqColors.forestDeep,
                                          ),
                                        ),
                                        StatusChip(
                                          status: sd.submission.status,
                                        ),
                                        if (sd.submission.xpAwarded > 0)
                                          XpPill(xp: sd.submission.xpAwarded),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${sd.challengeCategory} • ${friendlyDate(sd.submission.submittedAt)}',
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: GqColors.inkSubtle,
                                      ),
                                    ),
                                    if (sd.verification != null) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        sd.verification!.reason,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: GqColors.inkMuted,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Relevance: ${(sd.verification!.activityRelevanceScore * 100).round()}% • Similarity: ${(sd.verification!.similarityScore * 100).round()}% • Duplicate: ${sd.verification!.exactDuplicateFound ? "Yes" : "No"}',
                                        style: GqTheme.mono(
                                          fontSize: 10.5,
                                          color: GqColors.inkSubtle,
                                        ),
                                      ),
                                    ],
                                    if (sd.submission.reviewerNote != null &&
                                        sd
                                            .submission
                                            .reviewerNote!
                                            .isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        'Note: ${sd.submission.reviewerNote}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontStyle: FontStyle.italic,
                                          color: GqColors.forestMid,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                  ],
                ),
              ),
              const SizedBox(height: 22),
              // XP Transaction History
              GqSurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'XP Transaction History',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    if (o.recentTransactions.isEmpty)
                      const Text('No XP transactions recorded yet.')
                    else
                      for (final tx in o.recentTransactions)
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: GqColors.border),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      tx.reason,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13.5,
                                        color: GqColors.ink,
                                      ),
                                    ),
                                    Text(
                                      friendlyDate(tx.createdAt),
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        color: GqColors.inkSubtle,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '+${tx.amount} XP',
                                style: GqTheme.mono(
                                  fontSize: 13,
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
          ),
        ),
      ),
    );
  }
}
