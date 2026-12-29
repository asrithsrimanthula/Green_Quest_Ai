// ignore: deprecated_member_use
import 'package:flutter/material.dart' hide Badge;
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_motion.dart';
import '../widgets/gq_widgets.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  AdminOverviewDto? _overview;
  List<SubmissionDetailDto> _submissions = [];
  List<UserProfile> _users = [];
  List<ChallengeWithStatusDto> _challenges = [];
  List<ChallengeCategory> _categories = [];
  List<Badge> _badges = [];
  bool _flaggedOnly = false;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 5, vsync: this);
    _load();
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        client.admin.getOverview(),
        client.admin.listSubmissions(flaggedOnly: _flaggedOnly, limit: 100),
        client.admin.listUsers(limit: 100),
        client.challenge.listChallenges(),
        client.challenge.listCategories(),
        client.admin.listBadges(),
      ]);
      if (!mounted) return;
      setState(() {
        _overview = results[0] as AdminOverviewDto;
        _submissions = results[1] as List<SubmissionDetailDto>;
        _users = results[2] as List<UserProfile>;
        _challenges = results[3] as List<ChallengeWithStatusDto>;
        _categories = results[4] as List<ChallengeCategory>;
        _badges = results[5] as List<Badge>;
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

  Future<void> _reviewSubmission(
    SubmissionDetailDto item, {
    required bool approve,
  }) async {
    final reasonCtrl = TextEditingController(
      text: approve
          ? 'Verified photographic evidence supports challenge completion.'
          : 'Insufficient or duplicate evidence provided.',
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(approve ? 'Approve Submission' : 'Reject Submission'),
        content: SizedBox(
          width: 420,
          child: TextField(
            controller: reasonCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Moderation Reason (saved to audit trail)',
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: approve ? GqColors.emerald : GqColors.danger,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(approve ? 'Approve & Award XP' : 'Reject'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      final res = await client.admin.reviewSubmission(
        submissionId: item.submission.id!,
        approve: approve,
        reason: reasonCtrl.text.trim(),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(res.message),
          backgroundColor: approve ? GqColors.emerald : GqColors.danger,
        ),
      );
      _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$e'), backgroundColor: GqColors.danger),
      );
    }
  }

  void _openChallengeEditor({Challenge? existing}) {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final instrCtrl = TextEditingController(text: existing?.instructions ?? '');
    final objCtrl = TextEditingController(text: existing?.objective ?? '');
    final xpCtrl = TextEditingController(text: '${existing?.xpReward ?? 100}');
    final minCtrl = TextEditingController(
      text: '${existing?.estimatedMinutes ?? 30}',
    );
    final evCtrl = TextEditingController(
      text: existing?.requiredEvidence ?? '',
    );
    final guideCtrl = TextEditingController(text: existing?.guidelines ?? '');
    final kwCtrl = TextEditingController(
      text: existing?.verificationKeywords ?? 'eco',
    );
    var catId =
        existing?.categoryId ??
        (_categories.isNotEmpty ? _categories.first.id! : 1);
    var diff = existing?.difficulty ?? ChallengeDifficulty.medium;
    var freq = existing?.frequency ?? ChallengeFrequency.standard;
    var featured = existing?.isFeatured ?? false;

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: Text(existing == null ? 'Create Challenge' : 'Edit Challenge'),
          content: SingleChildScrollView(
            child: SizedBox(
              width: 520,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Title'),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<int>(
                    initialValue: catId,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: [
                      for (final c in _categories)
                        DropdownMenuItem(value: c.id, child: Text(c.name)),
                    ],
                    onChanged: (v) {
                      if (v != null) setModalState(() => catId = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<ChallengeDifficulty>(
                          initialValue: diff,
                          decoration: const InputDecoration(
                            labelText: 'Difficulty',
                          ),
                          items: [
                            for (final d in ChallengeDifficulty.values)
                              DropdownMenuItem(
                                value: d,
                                child: Text(GqColors.difficultyLabel(d)),
                              ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              setModalState(() {
                                diff = v;
                                xpCtrl.text = switch (v) {
                                  ChallengeDifficulty.easy => '50',
                                  ChallengeDifficulty.medium => '100',
                                  ChallengeDifficulty.hard => '200',
                                  ChallengeDifficulty.expert => '500',
                                };
                              });
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: xpCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'XP Reward',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<ChallengeFrequency>(
                          initialValue: freq,
                          decoration: const InputDecoration(
                            labelText: 'Schedule',
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: ChallengeFrequency.standard,
                              child: Text('Standard'),
                            ),
                            DropdownMenuItem(
                              value: ChallengeFrequency.weekly,
                              child: Text('Weekly'),
                            ),
                            DropdownMenuItem(
                              value: ChallengeFrequency.monthly,
                              child: Text('Monthly'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) setModalState(() => freq = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: minCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Est. Minutes',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: descCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Description'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: objCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Environmental Objective',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: instrCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Instructions',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: evCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Required Evidence',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: guideCtrl,
                    decoration: const InputDecoration(labelText: 'Guidelines'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: kwCtrl,
                    decoration: const InputDecoration(
                      labelText: 'AI Keywords (comma separated)',
                    ),
                  ),
                  SwitchListTile(
                    value: featured,
                    onChanged: (v) => setModalState(() => featured = v),
                    title: const Text('Featured challenge'),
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
                  await client.admin.saveChallenge(
                    challengeId: existing?.id,
                    title: titleCtrl.text,
                    categoryId: catId,
                    description: descCtrl.text,
                    instructions: instrCtrl.text,
                    objective: objCtrl.text,
                    difficulty: diff,
                    xpReward: int.tryParse(xpCtrl.text) ?? 100,
                    estimatedMinutes: int.tryParse(minCtrl.text) ?? 30,
                    requiredEvidence: evCtrl.text,
                    guidelines: guideCtrl.text,
                    verificationKeywords: kwCtrl.text,
                    frequency: freq,
                    isFeatured: featured,
                    isActive: existing?.isActive ?? true,
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop();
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
              child: const Text('Save Challenge'),
            ),
          ],
        ),
      ),
    );
  }

  void _openBadgeCreator() {
    final codeCtrl = TextEditingController();
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final thresholdCtrl = TextEditingController(text: '5');
    final bonusCtrl = TextEditingController(text: '50');
    var milestoneType = 'completions';

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Create Achievement Badge'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: codeCtrl,
                  decoration: const InputDecoration(labelText: 'Unique Code'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Badge Title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descCtrl,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: milestoneType,
                  decoration: const InputDecoration(
                    labelText: 'Milestone Type',
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'completions',
                      child: Text('Completions'),
                    ),
                    DropdownMenuItem(value: 'xp', child: Text('Total XP')),
                    DropdownMenuItem(
                      value: 'streak',
                      child: Text('Daily Streak'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setModalState(() => milestoneType = v);
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: thresholdCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Threshold',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: bonusCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'XP Bonus',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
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
                  await client.admin.createBadge(
                    code: codeCtrl.text,
                    title: titleCtrl.text,
                    description: descCtrl.text,
                    iconName: 'workspace_premium',
                    colorHex: '#15803D',
                    milestoneType: milestoneType,
                    threshold: int.tryParse(thresholdCtrl.text) ?? 5,
                    xpBonus: int.tryParse(bonusCtrl.text) ?? 50,
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop();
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
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const GqPageSkeleton(cardCount: 4);
    if (_error != null || _overview == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: EmptyStateView(
            icon: Icons.admin_panel_settings_rounded,
            title: 'Admin access required',
            description: _error ?? 'Unable to open Admin Dashboard.',
            action: ElevatedButton(
              onPressed: _load,
              child: const Text('Retry'),
            ),
          ),
        ),
      );
    }

    final ov = _overview!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                eyebrow: 'Platform Governance',
                title: 'GreenQuest AI Admin Console',
                subtitle:
                    'Moderate evidence, configure challenges & badges, manage accounts, and inspect the audit trail.',
                trailing: IconButton(
                  onPressed: _load,
                  tooltip: 'Refresh admin data',
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ),
              const SizedBox(height: 18),
              LayoutBuilder(
                builder: (context, c) {
                  final cols = c.maxWidth >= 820 ? 4 : 2;
                  final w = (c.maxWidth - (cols - 1) * 14) / cols;
                  return Wrap(
                    spacing: 14,
                    runSpacing: 14,
                    children: [
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Pending Review',
                          value: '${ov.pendingReviewCount}',
                          icon: Icons.hourglass_top_rounded,
                          accent: GqColors.amber,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Flagged Photos',
                          value: '${ov.flaggedCount}',
                          icon: Icons.flag_rounded,
                          accent: GqColors.danger,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Registered Users',
                          value: '${ov.totalUsers}',
                          icon: Icons.people_rounded,
                          accent: GqColors.sky,
                        ),
                      ),
                      SizedBox(
                        width: w,
                        child: StatKpiCard(
                          label: 'Approved Total',
                          value: '${ov.approvedCount}',
                          icon: Icons.verified_rounded,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.68),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.88),
                    width: 1.3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: GqColors.forestMid.withValues(alpha: 0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: TabBar(
                  controller: _tabs,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  labelColor: Colors.white,
                  unselectedLabelColor: GqColors.inkMuted,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [GqColors.forestMid, GqColors.emeraldBright],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  tabs: const [
                    Tab(text: 'Moderation Queue'),
                    Tab(text: 'Challenges'),
                    Tab(text: 'Users'),
                    Tab(text: 'Badges'),
                    Tab(text: 'Audit Trail'),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: TabBarView(
                  controller: _tabs,
                  children: [
                    _buildSubmissionsTab(),
                    _buildChallengesTab(),
                    _buildUsersTab(),
                    _buildBadgesTab(),
                    _buildAuditTab(ov.recentReviews),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubmissionsTab() {
    return Column(
      children: [
        Row(
          children: [
            FilterChip(
              label: const Text('Flagged duplicates/similar only'),
              selected: _flaggedOnly,
              onSelected: (v) {
                setState(() => _flaggedOnly = v);
                _load();
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        Expanded(
          child: _submissions.isEmpty
              ? const Center(child: Text('No submissions match this filter.'))
              : ListView.separated(
                  itemCount: _submissions.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final s = _submissions[index];
                    return GqSurfaceCard(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 110,
                            child: PrivateEvidenceImage(
                              submissionId: s.submission.id!,
                              fallbackCategory: s.challengeCategory,
                              fallbackIcon: 'eco',
                              height: 92,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      s.challengeTitle,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: GqColors.forestDeep,
                                      ),
                                    ),
                                    StatusChip(status: s.submission.status),
                                    if (s.submission.isFlaggedDuplicate)
                                      _FlagPill('EXACT DUP', GqColors.danger),
                                    if (s.submission.isFlaggedSimilar)
                                      _FlagPill('SIMILAR', GqColors.amber),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'By ${s.userDisplayName} (@${s.userUsername}) • ${friendlyDate(s.submission.submittedAt)}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: GqColors.inkSubtle,
                                  ),
                                ),
                                if (s.verification != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    s.verification!.reason,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: GqColors.inkMuted,
                                    ),
                                  ),
                                  Text(
                                    'AI Relevance ${(s.verification!.activityRelevanceScore * 100).round()}% • Similarity ${(s.verification!.similarityScore * 100).round()}%',
                                    style: GqTheme.mono(
                                      fontSize: 10.5,
                                      color: GqColors.inkSubtle,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    if (s.submission.status !=
                                        SubmissionStatus.approved)
                                      ElevatedButton.icon(
                                        onPressed: () =>
                                            _reviewSubmission(s, approve: true),
                                        icon: const Icon(
                                          Icons.check_rounded,
                                          size: 16,
                                        ),
                                        label: const Text('Approve'),
                                      ),
                                    if (s.submission.status !=
                                        SubmissionStatus.rejected)
                                      OutlinedButton.icon(
                                        style: OutlinedButton.styleFrom(
                                          foregroundColor: GqColors.danger,
                                        ),
                                        onPressed: () => _reviewSubmission(
                                          s,
                                          approve: false,
                                        ),
                                        icon: const Icon(
                                          Icons.close_rounded,
                                          size: 16,
                                        ),
                                        label: const Text('Reject'),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildChallengesTab() {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: () => _openChallengeEditor(),
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('New Challenge'),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            itemCount: _challenges.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final c = _challenges[i].challenge;
              return GqSurfaceCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: GqColors.forestDeep,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 8,
                            children: [
                              DifficultyChip(difficulty: c.difficulty),
                              Text(
                                '${c.categoryName} • ${c.completionCount} completed',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: GqColors.inkSubtle,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    XpPill(xp: c.xpReward),
                    IconButton(
                      tooltip: 'Edit',
                      onPressed: () => _openChallengeEditor(existing: c),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      tooltip: 'Delete/Deactivate',
                      onPressed: () async {
                        await client.admin.deleteChallenge(
                          challengeId: c.id!,
                          reason: 'Removed from admin console',
                        );
                        _load();
                      },
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: GqColors.danger,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildUsersTab() {
    return ListView.separated(
      itemCount: _users.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final u = _users[i];
        return GqSurfaceCard(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              UserAvatar(
                displayName: u.displayName,
                avatarUrl: u.avatarUrl,
                size: 38,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${u.displayName} (@${u.username})',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: GqColors.forestDeep,
                      ),
                    ),
                    Text(
                      'Lvl ${u.level} • ${u.totalXp} XP • ${u.completedCount} done${u.isAdmin ? " • ADMIN" : ""}${u.isSuspended ? " • SUSPENDED" : ""}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: GqColors.inkSubtle,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () async {
                  await client.admin.setUserAdmin(
                    userProfileId: u.id!,
                    isAdmin: !u.isAdmin,
                    reason: 'Role toggled via Admin Console',
                  );
                  _load();
                },
                child: Text(u.isAdmin ? 'Revoke Admin' : 'Make Admin'),
              ),
              TextButton(
                onPressed: () async {
                  try {
                    await client.admin.setUserSuspended(
                      userProfileId: u.id!,
                      isSuspended: !u.isSuspended,
                      reason: 'Account status toggled via Admin Console',
                    );
                    _load();
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$e'),
                        backgroundColor: GqColors.danger,
                      ),
                    );
                  }
                },
                child: Text(
                  u.isSuspended ? 'Reinstate' : 'Suspend',
                  style: TextStyle(
                    color: u.isSuspended ? GqColors.emerald : GqColors.danger,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadgesTab() {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: _openBadgeCreator,
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('New Badge'),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            itemCount: _badges.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final b = _badges[i];
              return GqSurfaceCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(
                      GqColors.iconFromName(b.iconName),
                      color: GqColors.fromHex(b.colorHex),
                      size: 26,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            b.title,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            '${b.description} (${b.milestoneType} >= ${b.threshold})',
                            style: const TextStyle(
                              fontSize: 12,
                              color: GqColors.inkSubtle,
                            ),
                          ),
                        ],
                      ),
                    ),
                    XpPill(xp: b.xpBonus),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAuditTab(List<AdminReview> reviews) {
    if (reviews.isEmpty) {
      return const Center(
        child: Text('No administrative actions recorded yet.'),
      );
    }
    return ListView.separated(
      itemCount: reviews.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final r = reviews[i];
        return GqSurfaceCard(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${r.actionType.name} • ${r.targetType} #${r.targetId}',
                      style: GqTheme.mono(
                        fontSize: 12,
                        color: GqColors.forestDeep,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      r.reason,
                      style: const TextStyle(fontSize: 13, color: GqColors.ink),
                    ),
                    Text(
                      'By ${r.adminDisplayName} • ${friendlyDate(r.createdAt)}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: GqColors.inkSubtle,
                      ),
                    ),
                  ],
                ),
              ),
              if (r.newValue != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: GqColors.surfaceAlt,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    r.newValue!,
                    style: GqTheme.mono(fontSize: 10.5),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _FlagPill extends StatelessWidget {
  final String text;
  final Color color;
  const _FlagPill(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}
