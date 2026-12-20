// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../utils/web_image_picker.dart';
import '../widgets/gq_widgets.dart';

class ChallengeExplorerScreen extends StatefulWidget {
  final bool isAuthenticated;
  final VoidCallback onRequireLogin;
  final ChallengeWithStatusDto? initialChallenge;
  final VoidCallback? onInitialChallengeHandled;

  const ChallengeExplorerScreen({
    super.key,
    required this.isAuthenticated,
    required this.onRequireLogin,
    this.initialChallenge,
    this.onInitialChallengeHandled,
  });

  @override
  State<ChallengeExplorerScreen> createState() =>
      _ChallengeExplorerScreenState();
}

class _ChallengeExplorerScreenState extends State<ChallengeExplorerScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<ChallengeCategory> _categories = [];
  List<ChallengeWithStatusDto> _challenges = [];
  int? _selectedCategoryId;
  ChallengeDifficulty? _selectedDifficulty;
  ChallengeFrequency? _selectedFrequency;
  String _statusFilter = 'all';
  int? _minXp;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
    if (widget.initialChallenge != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final c = widget.initialChallenge!;
        widget.onInitialChallengeHandled?.call();
        _openChallengeDetail(c);
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final cats = await client.challenge.listCategories();
      final items = await client.challenge.listChallenges(
        categoryId: _selectedCategoryId,
        difficulty: _selectedDifficulty,
        frequency: _selectedFrequency,
        minXp: _minXp,
        search: _searchController.text.trim().isEmpty
            ? null
            : _searchController.text.trim(),
        statusFilter: _statusFilter == 'all' ? null : _statusFilter,
      );
      if (!mounted) return;
      setState(() {
        _categories = cats;
        _challenges = items;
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

  void _openChallengeDetail(ChallengeWithStatusDto item) {
    showDialog<void>(
      context: context,
      builder: (ctx) => _ChallengeDetailDialog(
        item: item,
        isAuthenticated: widget.isAuthenticated,
        onRequireLogin: () {
          Navigator.of(ctx).pop();
          widget.onRequireLogin();
        },
        onSubmitted: () {
          _load();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                eyebrow: 'Challenge Explorer',
                title: 'Real-World Environmental Quests',
                subtitle:
                    'Choose a challenge, complete it sustainably, upload photo evidence, and earn server-verified XP.',
              ),
              const SizedBox(height: 18),
              // XP Schedule strip
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _XpLegendChip('Easy', 50, GqColors.emerald),
                  _XpLegendChip('Medium', 100, GqColors.amber),
                  _XpLegendChip('Hard', 200, GqColors.orange),
                  _XpLegendChip('Expert', 500, GqColors.purple),
                ],
              ),
              const SizedBox(height: 20),
              // Filter bar
              GqSurfaceCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        SizedBox(
                          width: 280,
                          child: TextField(
                            controller: _searchController,
                            onSubmitted: (_) => _load(),
                            decoration: InputDecoration(
                              hintText: 'Search challenges...',
                              prefixIcon: const Icon(Icons.search_rounded),
                              suffixIcon: _searchController.text.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.clear_rounded),
                                      onPressed: () {
                                        _searchController.clear();
                                        _load();
                                      },
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        DropdownButton<int?>(
                          value: _selectedCategoryId,
                          hint: const Text('Category'),
                          underline: const SizedBox.shrink(),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Categories'),
                            ),
                            for (final c in _categories)
                              DropdownMenuItem(
                                value: c.id,
                                child: Text(c.name),
                              ),
                          ],
                          onChanged: (v) {
                            setState(() => _selectedCategoryId = v);
                            _load();
                          },
                        ),
                        DropdownButton<ChallengeDifficulty?>(
                          value: _selectedDifficulty,
                          hint: const Text('Difficulty'),
                          underline: const SizedBox.shrink(),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Difficulties'),
                            ),
                            for (final d in ChallengeDifficulty.values)
                              DropdownMenuItem(
                                value: d,
                                child: Text(GqColors.difficultyLabel(d)),
                              ),
                          ],
                          onChanged: (v) {
                            setState(() => _selectedDifficulty = v);
                            _load();
                          },
                        ),
                        DropdownButton<int?>(
                          value: _minXp,
                          hint: const Text('Min XP'),
                          underline: const SizedBox.shrink(),
                          items: const [
                            DropdownMenuItem(
                              value: null,
                              child: Text('Any XP'),
                            ),
                            DropdownMenuItem(
                              value: 100,
                              child: Text('100+ XP'),
                            ),
                            DropdownMenuItem(
                              value: 200,
                              child: Text('200+ XP'),
                            ),
                            DropdownMenuItem(
                              value: 500,
                              child: Text('500+ XP'),
                            ),
                          ],
                          onChanged: (v) {
                            setState(() => _minXp = v);
                            _load();
                          },
                        ),
                        DropdownButton<ChallengeFrequency?>(
                          value: _selectedFrequency,
                          hint: const Text('Schedule'),
                          underline: const SizedBox.shrink(),
                          items: const [
                            DropdownMenuItem(value: null, child: Text('All')),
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
                            setState(() => _selectedFrequency = v);
                            _load();
                          },
                        ),
                        if (widget.isAuthenticated)
                          DropdownButton<String>(
                            value: _statusFilter,
                            underline: const SizedBox.shrink(),
                            items: const [
                              DropdownMenuItem(
                                value: 'all',
                                child: Text('All Status'),
                              ),
                              DropdownMenuItem(
                                value: 'todo',
                                child: Text('Not Started'),
                              ),
                              DropdownMenuItem(
                                value: 'pending',
                                child: Text('Pending Review'),
                              ),
                              DropdownMenuItem(
                                value: 'completed',
                                child: Text('Completed'),
                              ),
                            ],
                            onChanged: (v) {
                              if (v == null) return;
                              setState(() => _statusFilter = v);
                              _load();
                            },
                          ),
                        ElevatedButton.icon(
                          onPressed: _load,
                          icon: const Icon(Icons.filter_list_rounded, size: 17),
                          label: const Text('Apply'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              if (_loading)
                const Padding(
                  padding: EdgeInsets.all(48),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_error != null)
                EmptyStateView(
                  icon: Icons.error_outline_rounded,
                  title: 'Unable to load challenges',
                  description: _error!,
                  action: ElevatedButton(
                    onPressed: _load,
                    child: const Text('Retry'),
                  ),
                )
              else if (_challenges.isEmpty)
                EmptyStateView(
                  icon: Icons.search_off_rounded,
                  title: 'No matching challenges',
                  description:
                      'Try clearing one or more filters to browse all available environmental challenges.',
                  action: OutlinedButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _selectedCategoryId = null;
                        _selectedDifficulty = null;
                        _selectedFrequency = null;
                        _minXp = null;
                        _statusFilter = 'all';
                      });
                      _load();
                    },
                    child: const Text('Reset Filters'),
                  ),
                )
              else
                Column(
                  children: [
                    for (final item in _challenges) ...[
                      _ChallengeRowCard(
                        item: item,
                        onTap: () => _openChallengeDetail(item),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _XpLegendChip extends StatelessWidget {
  final String label;
  final int xp;
  final Color color;
  const _XpLegendChip(this.label, this.xp, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        '$label: $xp XP',
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ChallengeRowCard extends StatelessWidget {
  final ChallengeWithStatusDto item;
  final VoidCallback onTap;

  const _ChallengeRowCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = item.challenge;
    return GqSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: item.userCompleted
                  ? GqColors.mintWash
                  : GqColors.surfaceAlt,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              item.userCompleted
                  ? Icons.check_circle_rounded
                  : Icons.eco_rounded,
              color: item.userCompleted
                  ? GqColors.emerald
                  : GqColors.forestSoft,
              size: 22,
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
                      c.title,
                      style: GqTheme.display(
                        fontSize: 16.5,
                        color: GqColors.forestDeep,
                        letterSpacing: -0.2,
                      ),
                    ),
                    if (c.frequency != ChallengeFrequency.standard)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: GqColors.skyBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          c.frequency == ChallengeFrequency.weekly
                              ? 'WEEKLY'
                              : 'MONTHLY',
                          style: GqTheme.mono(
                            fontSize: 9.5,
                            color: GqColors.sky,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  c.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    color: GqColors.inkMuted,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    DifficultyChip(difficulty: c.difficulty),
                    if (item.userStatus != null)
                      StatusChip(status: item.userStatus!),
                    Text(
                      c.categoryName,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: GqColors.inkSubtle,
                      ),
                    ),
                    Text(
                      '~${c.estimatedMinutes} min',
                      style: const TextStyle(
                        fontSize: 12,
                        color: GqColors.inkSubtle,
                      ),
                    ),
                    Text(
                      '${c.completionCount} completed',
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
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              XpPill(xp: c.xpReward),
              const SizedBox(height: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: GqColors.inkSubtle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChallengeDetailDialog extends StatefulWidget {
  final ChallengeWithStatusDto item;
  final bool isAuthenticated;
  final VoidCallback onRequireLogin;
  final VoidCallback onSubmitted;

  const _ChallengeDetailDialog({
    required this.item,
    required this.isAuthenticated,
    required this.onRequireLogin,
    required this.onSubmitted,
  });

  @override
  State<_ChallengeDetailDialog> createState() => _ChallengeDetailDialogState();
}

class _ChallengeDetailDialogState extends State<_ChallengeDetailDialog> {
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _locCtrl = TextEditingController();
  PickedImageFile? _picked;
  bool _publicConsent = false;
  bool _submitting = false;
  String? _error;
  SubmissionResultDto? _result;

  @override
  void dispose() {
    _descCtrl.dispose();
    _locCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final file = await pickImageFile();
    if (file != null && mounted) {
      if (file.bytes.length > 8 * 1024 * 1024) {
        setState(() => _error = 'Please choose an image smaller than 8 MB.');
        return;
      }
      setState(() {
        _picked = file;
        _error = null;
      });
    }
  }

  Future<void> _submit() async {
    if (!widget.isAuthenticated) {
      widget.onRequireLogin();
      return;
    }
    if (_picked == null) {
      setState(
        () => _error = 'Please select a photograph as activity evidence.',
      );
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      final init = await client.submission.createEvidenceUpload(
        challengeId: widget.item.challenge.id!,
        fileName: _picked!.name,
        contentType: _picked!.contentType,
      );

      final uploader = FileUploader(init.uploadDescription);
      final uploaded = await uploader.uploadByteData(
        _picked!.bytes.buffer.asByteData(
          _picked!.bytes.offsetInBytes,
          _picked!.bytes.lengthInBytes,
        ),
      );
      if (!uploaded) {
        throw Exception('File upload did not complete. Please retry.');
      }

      final res = await client.submission.submitEvidence(
        challengeId: widget.item.challenge.id!,
        storagePath: init.storagePath,
        description: _descCtrl.text.trim().isEmpty
            ? null
            : _descCtrl.text.trim(),
        locationLabel: _locCtrl.text.trim().isEmpty
            ? null
            : _locCtrl.text.trim(),
        isPublicConsent: _publicConsent,
      );

      if (!mounted) return;
      setState(() {
        _result = res;
        _submitting = false;
      });
      widget.onSubmitted();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.item.challenge;
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 740, maxHeight: 820),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              decoration: const BoxDecoration(
                color: GqColors.forestDeep,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.categoryName.toUpperCase(),
                          style: GqTheme.mono(
                            fontSize: 10.5,
                            color: GqColors.sproutLime,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          c.title,
                          style: GqTheme.display(
                            fontSize: 20,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  XpPill(xp: c.xpReward, dark: true),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: _result != null
                    ? _buildResultView(_result!)
                    : _buildFormView(c),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultView(SubmissionResultDto res) {
    final v = res.verification;
    final status = res.submission.status;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: GqColors.statusBg(status),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  status == SubmissionStatus.approved
                      ? Icons.verified_rounded
                      : status == SubmissionStatus.rejected
                      ? Icons.block_rounded
                      : Icons.hourglass_top_rounded,
                  size: 40,
                  color: GqColors.statusColor(status),
                ),
              ),
              const SizedBox(height: 12),
              StatusChip(status: status),
              const SizedBox(height: 10),
              Text(
                res.message,
                textAlign: TextAlign.center,
                style: GqTheme.display(
                  fontSize: 19,
                  color: GqColors.forestDeep,
                ),
              ),
              if (res.xpAwardedNow > 0) ...[
                const SizedBox(height: 10),
                Text(
                  'New Total XP: ${res.newTotalXp} • Level ${res.newLevel} • Streak: ${res.newStreak}d',
                  style: GqTheme.mono(
                    fontSize: 12.5,
                    color: GqColors.emerald,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (res.unlockedBadges.isNotEmpty) ...[
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: GqColors.amberBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: GqColors.amber.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.workspace_premium_rounded,
                  color: GqColors.amber,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Unlocked Badge(s): ${res.unlockedBadges.map((b) => b.title).join(', ')}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: GqColors.amber,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        if (v != null) ...[
          const SizedBox(height: 20),
          GqSurfaceCard(
            color: GqColors.paper,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AI Verification Report',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                    color: GqColors.forestDeep,
                  ),
                ),
                const SizedBox(height: 8),
                Text(v.reason, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _DiagPill(
                      'Relevance',
                      '${(v.activityRelevanceScore * 100).round()}%',
                    ),
                    _DiagPill(
                      'Similarity',
                      '${(v.similarityScore * 100).round()}%',
                    ),
                    _DiagPill(
                      'Exact Duplicate',
                      v.exactDuplicateFound ? 'Yes' : 'No',
                    ),
                    _DiagPill('Model', v.modelVersion),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'SHA-256: ${v.sha256Hash.substring(0, 20)}... • pHash: ${v.perceptualHash}',
                  style: GqTheme.mono(
                    fontSize: 10.5,
                    color: GqColors.inkSubtle,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ),
      ],
    );
  }

  Widget _buildFormView(Challenge c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 6,
          children: [
            DifficultyChip(difficulty: c.difficulty),
            Chip(
              label: Text('~${c.estimatedMinutes} min'),
              backgroundColor: GqColors.surfaceAlt,
              side: BorderSide.none,
            ),
            if (widget.item.userCompleted)
              const Chip(
                avatar: Icon(
                  Icons.check_circle_rounded,
                  size: 16,
                  color: GqColors.emerald,
                ),
                label: Text('Completed'),
                backgroundColor: GqColors.mintWash,
                side: BorderSide.none,
              ),
          ],
        ),
        const SizedBox(height: 14),
        Text(c.description, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 16),
        _InfoBlock('Environmental Objective', c.objective),
        const SizedBox(height: 12),
        _InfoBlock('Step-by-Step Instructions', c.instructions),
        const SizedBox(height: 12),
        _InfoBlock('Required Photo Evidence', c.requiredEvidence),
        const SizedBox(height: 12),
        _InfoBlock('Completion Guidelines', c.guidelines),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 16),
        Text(
          'Submit Activity Evidence',
          style: GqTheme.display(fontSize: 18, color: GqColors.forestDeep),
        ),
        const SizedBox(height: 6),
        const Text(
          'Upload a clear photograph of your completed activity. Our AI service checks exact/perceptual duplicates and visual relevance cues.',
          style: TextStyle(fontSize: 12.5, color: GqColors.inkMuted),
        ),
        const SizedBox(height: 14),
        if (!widget.isAuthenticated)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: GqColors.mintWash,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: GqColors.mintBorder),
            ),
            child: Row(
              children: [
                const Icon(Icons.lock_outline_rounded, color: GqColors.emerald),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Sign in or register to submit photo evidence and earn XP.',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: GqColors.forestDeep,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: widget.onRequireLogin,
                  child: const Text('Sign In'),
                ),
              ],
            ),
          )
        else ...[
          InkWell(
            onTap: _submitting ? null : _pickPhoto,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 160),
              decoration: BoxDecoration(
                color: GqColors.paper,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _picked != null ? GqColors.emerald : GqColors.border,
                  width: 1.5,
                ),
              ),
              child: _picked != null
                  ? Column(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(13),
                          ),
                          child: Image.memory(
                            _picked!.bytes,
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                color: GqColors.emerald,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '${_picked!.name} (${(_picked!.bytes.length / 1024).round()} KB)',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: _submitting ? null : _pickPhoto,
                                child: const Text('Change'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : const Padding(
                      padding: EdgeInsets.all(28),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.cloud_upload_rounded,
                            size: 40,
                            color: GqColors.emerald,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Click to select a photo (JPEG, PNG, WebP • max 8 MB)',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: GqColors.forestDeep,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Stored securely in Serverpod Cloud Storage',
                            style: TextStyle(
                              fontSize: 12,
                              color: GqColors.inkSubtle,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _descCtrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Activity notes (optional)',
              hintText: 'Briefly describe what you did and where...',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _locCtrl,
            decoration: const InputDecoration(
              labelText:
                  'General location / campus (optional, with permission)',
              hintText: 'e.g., Central Park, North Campus',
              prefixIcon: Icon(Icons.place_outlined),
            ),
          ),
          const SizedBox(height: 10),
          CheckboxListTile(
            value: _publicConsent,
            onChanged: (v) => setState(() => _publicConsent = v ?? false),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text(
              'Permission to feature on the public "Green Actions. Real Achievements." showcase if approved.',
              style: TextStyle(fontSize: 12.5, color: GqColors.inkMuted),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GqColors.dangerBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                _error!,
                style: const TextStyle(color: GqColors.danger, fontSize: 12.5),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: _submitting
                    ? null
                    : () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: _submitting ? null : _submit,
                icon: _submitting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.auto_awesome_rounded, size: 17),
                label: Text(_submitting ? 'Verifying...' : 'Upload & Verify'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String title;
  final String body;
  const _InfoBlock(this.title, this.body);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: GqColors.paper,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: GqColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12.5,
              color: GqColors.forestDeep,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            body,
            style: const TextStyle(
              fontSize: 13,
              color: GqColors.inkMuted,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _DiagPill extends StatelessWidget {
  final String label;
  final String value;
  const _DiagPill(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: GqColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: GqColors.border),
      ),
      child: Text(
        '$label: $value',
        style: GqTheme.mono(fontSize: 11, color: GqColors.forestDeep),
      ),
    );
  }
}
