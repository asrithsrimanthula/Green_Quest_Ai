import 'dart:typed_data';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../utils/web_image_picker.dart';
import '../widgets/gq_motion.dart';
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
  static const int _maxAvatarBytes = 4 * 1024 * 1024;

  ProfileOverviewDto? _overview;
  List<SubmissionDetailDto> _submissions = [];
  bool _loading = true;
  bool _avatarBusy = false;
  Uint8List? _avatarPreviewBytes;
  String? _avatarError;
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

  Future<void> _pickAndUploadAvatar() async {
    if (_avatarBusy || _overview == null) return;
    final file = await pickImageFile();
    if (file == null || !mounted) return;
    if (file.bytes.length > _maxAvatarBytes) {
      setState(
        () => _avatarError = 'Please choose an image smaller than 4 MB.',
      );
      return;
    }

    final previousUrl = _overview!.profile.avatarUrl;
    setState(() {
      _avatarBusy = true;
      _avatarError = null;
      _avatarPreviewBytes = file.bytes;
    });

    try {
      final init = await client.gamification.createAvatarUpload(
        fileName: file.name,
        contentType: file.contentType,
      );
      final uploader = FileUploader(init.uploadDescription);
      final uploaded = await uploader.uploadByteData(
        file.bytes.buffer.asByteData(
          file.bytes.offsetInBytes,
          file.bytes.lengthInBytes,
        ),
      );
      if (!uploaded) {
        throw Exception('Upload did not complete. Please try again.');
      }

      final updatedProfile = await client.gamification.setAvatar(
        storagePath: init.storagePath,
      );
      if (previousUrl != null && previousUrl.isNotEmpty) {
        UserAvatar.evictCache(previousUrl);
      }
      if (updatedProfile.avatarUrl != null &&
          updatedProfile.avatarUrl!.isNotEmpty) {
        UserAvatar.primeCache(updatedProfile.avatarUrl!, file.bytes);
      }

      if (!mounted) return;
      final o = _overview!;
      setState(() {
        _overview = o.copyWith(profile: updatedProfile);
        _avatarPreviewBytes = null;
        _avatarBusy = false;
      });
      widget.onProfileUpdated();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile picture (DP) updated!'),
          backgroundColor: GqColors.emerald,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _avatarError = e is GreenQuestException ? e.message : '$e';
        _avatarPreviewBytes = null;
        _avatarBusy = false;
      });
    }
  }

  Future<void> _removeAvatar() async {
    if (_avatarBusy || _overview == null) return;
    final previousUrl = _overview!.profile.avatarUrl;
    setState(() {
      _avatarBusy = true;
      _avatarError = null;
    });

    try {
      final updatedProfile = await client.gamification.removeAvatar();
      if (previousUrl != null && previousUrl.isNotEmpty) {
        UserAvatar.evictCache(previousUrl);
      }
      if (!mounted) return;
      final o = _overview!;
      setState(() {
        _overview = o.copyWith(profile: updatedProfile);
        _avatarPreviewBytes = null;
        _avatarBusy = false;
      });
      widget.onProfileUpdated();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile picture removed.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _avatarError = e is GreenQuestException ? e.message : '$e';
        _avatarBusy = false;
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
    if (_loading) return const GqPageSkeleton(cardCount: 4);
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
                enableSheen: true,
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
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: GqColors.emerald.withValues(
                                        alpha: 0.45,
                                      ),
                                      width: 2,
                                    ),
                                  ),
                                  child: UserAvatar(
                                    displayName: p.displayName,
                                    avatarUrl: p.avatarUrl,
                                    previewBytes: _avatarPreviewBytes,
                                    size: 74,
                                  ),
                                ),
                                if (_avatarBusy)
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black.withValues(
                                          alpha: 0.42,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: Alignment.center,
                                      child: const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                Positioned(
                                  right: -2,
                                  bottom: -2,
                                  child: Material(
                                    color: GqColors.emerald,
                                    shape: const CircleBorder(),
                                    elevation: 2,
                                    child: InkWell(
                                      customBorder: const CircleBorder(),
                                      onTap: _avatarBusy
                                          ? null
                                          : _pickAndUploadAvatar,
                                      child: const Padding(
                                        padding: EdgeInsets.all(7),
                                        child: Icon(
                                          Icons.photo_camera_rounded,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
                                if (p.avatarUrl != null &&
                                    p.avatarUrl!.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  TextButton.icon(
                                    onPressed: _avatarBusy
                                        ? null
                                        : _removeAvatar,
                                    style: TextButton.styleFrom(
                                      foregroundColor: GqColors.danger,
                                      padding: EdgeInsets.zero,
                                      visualDensity: VisualDensity.compact,
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    icon: const Icon(
                                      Icons.delete_outline_rounded,
                                      size: 14,
                                    ),
                                    label: const Text(
                                      'Remove DP',
                                      style: TextStyle(fontSize: 12),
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
                    if (_avatarError != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: GqColors.dangerBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _avatarError!,
                          style: const TextStyle(
                            color: GqColors.danger,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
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
                    GqAnimatedProgressBar(
                      value: o.levelProgressRatio,
                      height: 10,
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
                            for (var i = 0; i < o.badges.length; i++)
                              SizedBox(
                                width: w,
                                child: GqStaggeredItem(
                                  index: i,
                                  child: GqGlowHighlight(
                                    enabled: o.badges[i].earned,
                                    glowColor: GqColors.fromHex(
                                      o.badges[i].badge.colorHex,
                                    ),
                                    borderRadius: 16,
                                    child: Container(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: o.badges[i].earned
                                              ? [
                                                  GqColors.fromHex(
                                                    o.badges[i].badge.colorHex,
                                                  ).withValues(alpha: 0.16),
                                                  Colors.white.withValues(
                                                    alpha: 0.72,
                                                  ),
                                                ]
                                              : [
                                                  Colors.white.withValues(
                                                    alpha: 0.64,
                                                  ),
                                                  GqColors.paper.withValues(
                                                    alpha: 0.50,
                                                  ),
                                                ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                          color: o.badges[i].earned
                                              ? GqColors.fromHex(
                                                  o.badges[i].badge.colorHex,
                                                ).withValues(alpha: 0.52)
                                              : Colors.white.withValues(
                                                  alpha: 0.85,
                                                ),
                                          width: 1.3,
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
                                                  o.badges[i].badge.iconName,
                                                ),
                                                color: o.badges[i].earned
                                                    ? GqColors.fromHex(
                                                        o
                                                            .badges[i]
                                                            .badge
                                                            .colorHex,
                                                      )
                                                    : GqColors.inkSubtle,
                                                size: 22,
                                              ),
                                              const Spacer(),
                                              if (o.badges[i].earned)
                                                const Icon(
                                                  Icons.verified_rounded,
                                                  size: 16,
                                                  color: GqColors.emeraldBright,
                                                )
                                              else
                                                Text(
                                                  '${o.badges[i].currentValue}/${o.badges[i].targetValue}',
                                                  style: GqTheme.mono(
                                                    fontSize: 10.5,
                                                    color: GqColors.inkSubtle,
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            o.badges[i].badge.title,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13.5,
                                              color: o.badges[i].earned
                                                  ? GqColors.forestDeep
                                                  : GqColors.inkMuted,
                                            ),
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            o.badges[i].badge.description,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              color: GqColors.inkSubtle,
                                            ),
                                          ),
                                          if (!o.badges[i].earned) ...[
                                            const SizedBox(height: 10),
                                            GqAnimatedProgressBar(
                                              value:
                                                  o.badges[i].targetValue <= 0
                                                  ? 0
                                                  : o.badges[i].currentValue /
                                                        o.badges[i].targetValue,
                                              height: 6,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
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
