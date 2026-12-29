import 'dart:convert';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../utils/web_image_picker.dart';
import '../widgets/gq_motion.dart';
import '../widgets/gq_widgets.dart';

/// Dedicated "Upload Evidence & AI Duplicate Check" portal where users can:
/// 1. Select any active environmental challenge
/// 2. Upload a real-world activity photograph with live preview
/// 3. Run SHA-256 exact duplicate detection, 64-bit dHash perceptual similarity,
///    48-dim visual embedding matching, and AI category relevance verification
/// 4. View the detailed Verification & Duplicate Report immediately
/// 5. Inspect their recent submissions & test re-uploading duplicates safely
class UploadEvidenceScreen extends StatefulWidget {
  final bool isAuthenticated;
  final VoidCallback onRequireLogin;
  final VoidCallback onRequireRegister;
  final int? initialChallengeId;
  final VoidCallback? onSubmissionComplete;

  const UploadEvidenceScreen({
    super.key,
    required this.isAuthenticated,
    required this.onRequireLogin,
    required this.onRequireRegister,
    this.initialChallengeId,
    this.onSubmissionComplete,
  });

  @override
  State<UploadEvidenceScreen> createState() => _UploadEvidenceScreenState();
}

class _UploadEvidenceScreenState extends State<UploadEvidenceScreen> {
  final _descCtrl = TextEditingController();
  final _locCtrl = TextEditingController();

  List<ChallengeWithStatusDto> _challenges = [];
  List<SubmissionDetailDto> _mySubmissions = [];
  Set<int> _registeredIds = {};
  int? _selectedChallengeId;
  PickedImageFile? _picked;
  bool _publicConsent = true;
  bool _loading = true;
  bool _registering = false;
  bool _submitting = false;
  String? _error;
  SubmissionResultDto? _lastResult;

  @override
  void initState() {
    super.initState();
    _selectedChallengeId = widget.initialChallengeId;
    _load();
  }

  @override
  void didUpdateWidget(covariant UploadEvidenceScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isAuthenticated != widget.isAuthenticated) {
      _load();
    }
    if (widget.initialChallengeId != null &&
        widget.initialChallengeId != oldWidget.initialChallengeId) {
      setState(() => _selectedChallengeId = widget.initialChallengeId);
    }
  }

  @override
  void dispose() {
    _descCtrl.dispose();
    _locCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final challenges = await client.challenge.listChallenges();
      List<SubmissionDetailDto> subs = [];
      Set<int> regIds = {};
      if (widget.isAuthenticated) {
        subs = await client.submission.mySubmissions(limit: 20);
        regIds = (await client.challenge.myRegisteredChallengeIds()).toSet();
      }
      if (!mounted) return;
      setState(() {
        _challenges = challenges;
        _mySubmissions = subs;
        _registeredIds = regIds;
        if (_selectedChallengeId == null ||
            !_challenges.any((c) => c.challenge.id == _selectedChallengeId)) {
          _selectedChallengeId = _challenges.isNotEmpty
              ? _challenges.first.challenge.id
              : null;
        }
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

  Future<void> _pickPhoto() async {
    final file = await pickImageFile();
    if (file == null || !mounted) return;
    if (file.bytes.length > 8 * 1024 * 1024) {
      setState(() => _error = 'Please choose an image smaller than 8 MB.');
      return;
    }
    setState(() {
      _picked = file;
      _error = null;
    });
  }

  bool _isItemRegistered(ChallengeWithStatusDto item) {
    final id = item.challenge.id;
    return (id != null && _registeredIds.contains(id)) ||
        item.userCompleted ||
        item.userAttempts > 0;
  }

  ChallengeWithStatusDto? get _selectedItem {
    for (final c in _challenges) {
      if (c.challenge.id == _selectedChallengeId) return c;
    }
    return null;
  }

  bool get _isSelectedRegistered {
    final item = _selectedItem;
    if (item == null) return false;
    return _isItemRegistered(item);
  }

  Future<void> _registerForSelectedChallenge() async {
    if (!widget.isAuthenticated) {
      widget.onRequireLogin();
      return;
    }
    final item = _selectedItem;
    final challengeId = item?.challenge.id;
    if (item == null || challengeId == null || _registering) return;

    setState(() {
      _registering = true;
      _error = null;
    });
    try {
      await client.challenge.registerForChallenge(challengeId);
      if (!mounted) return;
      setState(() {
        _registeredIds = {..._registeredIds, challengeId};
        _registering = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Applied for "${item.challenge.title}"! Complete the task and upload your evidence photo.',
          ),
          backgroundColor: GqColors.emerald,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e is GreenQuestException ? e.message : '$e';
        _registering = false;
      });
    }
  }

  Future<void> _withdrawFromSelectedChallenge() async {
    final item = _selectedItem;
    final challengeId = item?.challenge.id;
    if (item == null || challengeId == null || _registering || _submitting) {
      return;
    }
    setState(() {
      _registering = true;
      _error = null;
    });
    try {
      await client.challenge.unregisterFromChallenge(challengeId);
      if (!mounted) return;
      final updated = {..._registeredIds}..remove(challengeId);
      setState(() {
        _registeredIds = updated;
        _picked = null;
        _registering = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e is GreenQuestException ? e.message : '$e';
        _registering = false;
      });
    }
  }

  Future<void> _uploadAndVerify() async {
    if (!widget.isAuthenticated) {
      widget.onRequireLogin();
      return;
    }
    final challengeId = _selectedChallengeId;
    if (challengeId == null) {
      setState(() => _error = 'Please select an environmental challenge.');
      return;
    }
    if (!_isSelectedRegistered) {
      setState(
        () => _error =
            'Please apply/register for this challenge before uploading evidence.',
      );
      return;
    }
    if (_picked == null) {
      setState(
        () => _error = 'Please choose an activity photograph to verify.',
      );
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      final init = await client.submission.createEvidenceUpload(
        challengeId: challengeId,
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
        throw Exception('File upload failed. Please try again.');
      }

      final res = await client.submission.submitEvidence(
        challengeId: challengeId,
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
        _lastResult = res;
        _submitting = false;
      });
      widget.onSubmissionComplete?.call();
      await _load();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e is GreenQuestException ? e.message : '$e';
        _submitting = false;
      });
    }
  }

  Challenge? get _selectedChallenge {
    for (final c in _challenges) {
      if (c.challenge.id == _selectedChallengeId) return c.challenge;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 960;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                eyebrow: 'AI Verification Portal',
                title: 'Upload Activity Evidence',
                subtitle:
                    'Submit your real-world environmental action photo. Our server + Python AI service automatically checks SHA-256 exact duplicates, perceptual similarity (dHash + embeddings), and visual relevance before rewarding XP.',
              ),
              const SizedBox(height: 18),
              // Pipeline steps strip
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _PipelinePill(
                    Icons.touch_app_rounded,
                    '1. Select Challenge',
                  ),
                  _PipelinePill(
                    Icons.how_to_reg_rounded,
                    '2. Apply / Register',
                  ),
                  _PipelinePill(
                    Icons.fingerprint_rounded,
                    '3. Upload & Duplicate Check',
                  ),
                  _PipelinePill(
                    Icons.auto_awesome_rounded,
                    '4. Challenge Relevance & XP',
                  ),
                ],
              ),
              const SizedBox(height: 22),
              if (_loading)
                const GqPageSkeleton(cardCount: 3)
              else ...[
                if (!widget.isAuthenticated) ...[
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 22),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: GqColors.mintWash,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: GqColors.mintBorder),
                    ),
                    child: Wrap(
                      spacing: 14,
                      runSpacing: 12,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.lock_outline_rounded,
                              color: GqColors.emerald,
                            ),
                            SizedBox(width: 10),
                            Flexible(
                              child: Text(
                                'Sign in or create an account to upload evidence, run AI duplicate detection, and earn XP.',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: GqColors.forestDeep,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Wrap(
                          spacing: 10,
                          children: [
                            OutlinedButton(
                              onPressed: widget.onRequireLogin,
                              child: const Text('Sign In'),
                            ),
                            ElevatedButton.icon(
                              onPressed: widget.onRequireRegister,
                              icon: const Icon(
                                Icons.person_add_rounded,
                                size: 17,
                              ),
                              label: const Text('Create Account'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 6,
                        child: GqPageEntrance(child: _buildUploadCard()),
                      ),
                      const SizedBox(width: 22),
                      Expanded(
                        flex: 5,
                        child: GqPageEntrance(
                          delay: const Duration(milliseconds: 90),
                          child: _buildReportCard(),
                        ),
                      ),
                    ],
                  )
                else ...[
                  _buildUploadCard(),
                  const SizedBox(height: 20),
                  _buildReportCard(),
                ],
                const SizedBox(height: 28),
                _buildRecentSubmissions(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUploadCard() {
    final selectedItem = _selectedItem;
    final challenge = _selectedChallenge;
    final isRegistered = _isSelectedRegistered;
    final cues = (challenge?.verificationKeywords ?? '')
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return GqSurfaceCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '1. Select Environmental Challenge',
            style: GqTheme.display(fontSize: 17, color: GqColors.forestDeep),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<int>(
            initialValue: _selectedChallengeId,
            isExpanded: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.eco_outlined),
              hintText: 'Choose a challenge',
            ),
            items: [
              for (final item in _challenges)
                DropdownMenuItem<int>(
                  value: item.challenge.id,
                  child: Text(
                    widget.isAuthenticated
                        ? '${item.challenge.title}  •  ${item.challenge.xpReward} XP  [${item.userCompleted ? 'Completed' : (_isItemRegistered(item) ? 'Registered' : 'Apply First')}]'
                        : '${item.challenge.title}  •  ${GqColors.difficultyLabel(item.challenge.difficulty)} (${item.challenge.xpReward} XP)',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: _submitting || _registering
                ? null
                : (v) => setState(() {
                    _selectedChallengeId = v;
                    _error = null;
                    _lastResult = null;
                  }),
          ),
          if (challenge != null) ...[
            const SizedBox(height: 12),
            Container(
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
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      DifficultyChip(difficulty: challenge.difficulty),
                      XpPill(xp: challenge.xpReward),
                      Text(
                        challenge.categoryName,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: GqColors.inkMuted,
                        ),
                      ),
                      if (widget.isAuthenticated)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: selectedItem?.userCompleted == true
                                ? GqColors.mintWash
                                : isRegistered
                                ? GqColors.skyBg
                                : GqColors.amberBg,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            selectedItem?.userCompleted == true
                                ? 'COMPLETED'
                                : isRegistered
                                ? 'REGISTERED'
                                : 'APPLY FIRST',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: selectedItem?.userCompleted == true
                                  ? GqColors.emerald
                                  : isRegistered
                                  ? GqColors.sky
                                  : GqColors.amber,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Objective: ${challenge.objective}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: GqColors.ink,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Required evidence: ${challenge.requiredEvidence}',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: GqColors.inkMuted,
                      height: 1.45,
                    ),
                  ),
                  if (cues.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        for (final kw in cues)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: GqColors.surfaceAlt,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              kw,
                              style: GqTheme.mono(
                                fontSize: 10,
                                color: GqColors.forestMid,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          if (widget.isAuthenticated && challenge != null && !isRegistered) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: GqColors.skyBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: GqColors.sky.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.app_registration_rounded,
                        color: GqColors.sky,
                        size: 24,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '2. Apply / Register First to Unlock Upload',
                          style: GqTheme.display(
                            fontSize: 17,
                            color: GqColors.forestDeep,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    challenge.instructions,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: GqColors.inkMuted,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Click below to apply/register for this challenge. After registering, complete the activity and the evidence upload & AI verification controls will unlock right here.',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: GqColors.forestDeep,
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: GqColors.dangerBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _error!,
                        style: const TextStyle(
                          color: GqColors.danger,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _registering
                          ? null
                          : _registerForSelectedChallenge,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      icon: _registering
                          ? const SizedBox(
                              width: 17,
                              height: 17,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.how_to_reg_rounded, size: 19),
                      label: Text(
                        _registering
                            ? 'Registering...'
                            : 'Apply & Register for This Challenge',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            if (widget.isAuthenticated &&
                selectedItem != null &&
                isRegistered &&
                selectedItem.userAttempts == 0 &&
                !selectedItem.userCompleted)
              Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: GqColors.mintWash,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: GqColors.mintBorder),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.event_available_rounded,
                      color: GqColors.emerald,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'You are registered! Upload your completed activity photo below.',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: GqColors.forestDeep,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _registering || _submitting
                          ? null
                          : _withdrawFromSelectedChallenge,
                      child: const Text('Withdraw'),
                    ),
                  ],
                ),
              ),
            Text(
              '2. Upload Activity Photograph',
              style: GqTheme.display(fontSize: 17, color: GqColors.forestDeep),
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: _submitting ? null : _pickPhoto,
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 200),
                decoration: BoxDecoration(
                  color: GqColors.paper,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _picked != null ? GqColors.emerald : GqColors.border,
                    width: _picked != null ? 2 : 1.5,
                  ),
                ),
                child: _picked != null
                    ? Column(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(14),
                            ),
                            child: Image.memory(
                              _picked!.bytes,
                              height: 250,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: GqColors.emerald,
                                  size: 19,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${_picked!.name} • ${(_picked!.bytes.length / 1024).round()} KB',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: _submitting ? null : _pickPhoto,
                                  icon: const Icon(
                                    Icons.swap_horiz_rounded,
                                    size: 17,
                                  ),
                                  label: const Text('Change'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : const Padding(
                        padding: EdgeInsets.all(32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.cloud_upload_rounded,
                              size: 46,
                              color: GqColors.emerald,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Click to select your evidence photo',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                color: GqColors.forestDeep,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Supports JPEG, PNG, WebP (up to 8 MB) • Stored securely in Serverpod Cloud Storage',
                              textAlign: TextAlign.center,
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
            const SizedBox(height: 18),
            Text(
              '3. Optional Details & Public Consent',
              style: GqTheme.display(fontSize: 17, color: GqColors.forestDeep),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _descCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Activity description (optional)',
                hintText:
                    'Share a quick note about the activity you completed...',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _locCtrl,
              decoration: const InputDecoration(
                labelText: 'Location / Campus (optional)',
                hintText: 'e.g., Central Park, Main Campus',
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
                'Feature this approved photo in "Green Actions. Real Achievements." on the landing page.',
                style: TextStyle(fontSize: 12.5, color: GqColors.inkMuted),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: GqColors.dangerBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: GqColors.danger.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  _error!,
                  style: const TextStyle(
                    color: GqColors.danger,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submitting ? null : _uploadAndVerify,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                icon: _submitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.verified_user_rounded, size: 19),
                label: Text(
                  _submitting
                      ? 'Uploading, Checking Duplicates & Verifying...'
                      : (widget.isAuthenticated
                            ? 'Upload, Detect Duplicates & Verify'
                            : 'Sign In to Upload & Verify'),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReportCard() {
    final res = _lastResult;
    if (res == null) {
      return GqSurfaceCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.shield_rounded, color: GqColors.emerald),
                const SizedBox(width: 8),
                Text(
                  'Live AI Verification Report',
                  style: GqTheme.display(
                    fontSize: 18,
                    color: GqColors.forestDeep,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'After you upload an activity photograph, the complete verification and duplicate-detection report will appear here:',
              style: TextStyle(fontSize: 13.5, color: GqColors.inkMuted),
            ),
            const SizedBox(height: 16),
            _ReportCheckPreview(
              Icons.fingerprint_rounded,
              'Exact Duplicate Detection (SHA-256)',
              'Identical photos across your account or other users are blocked immediately to prevent duplicate XP rewards.',
            ),
            const SizedBox(height: 12),
            _ReportCheckPreview(
              Icons.compare_rounded,
              'Similar Image Detection (64-bit dHash + Embeddings)',
              'Resized, compressed, or edited versions are flagged fairly for manual review instead of auto-rejected as fraud.',
            ),
            const SizedBox(height: 12),
            _ReportCheckPreview(
              Icons.auto_awesome_rounded,
              'Activity Relevance Scoring',
              'Checks visual cues (foliage, soil, water containers, sorted diversity, lighting) for the chosen category.',
            ),
            const SizedBox(height: 12),
            _ReportCheckPreview(
              Icons.bolt_rounded,
              'Secure XP & Badge Award',
              'Approved submissions atomically award server-verified XP, update streaks, unlock badges, and refresh leaderboards.',
            ),
          ],
        ),
      );
    }

    final status = res.submission.status;
    final v = res.verification;
    final isApproved = status == SubmissionStatus.approved;
    final isRejected = status == SubmissionStatus.rejected;
    final labels = _decodeLabels(v?.matchedLabels);

    return GqSurfaceCard(
      padding: const EdgeInsets.all(24),
      border: Border.all(
        color: GqColors.statusColor(status).withValues(alpha: 0.45),
        width: 1.5,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: GqColors.statusBg(status),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isApproved
                      ? Icons.verified_rounded
                      : isRejected
                      ? Icons.block_rounded
                      : Icons.hourglass_top_rounded,
                  color: GqColors.statusColor(status),
                  size: 26,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StatusChip(status: status),
                    const SizedBox(height: 4),
                    Text(
                      isApproved
                          ? 'Activity Verified & Approved!'
                          : isRejected
                          ? 'Duplicate Detected — Blocked'
                          : 'Queued for Manual Review',
                      style: GqTheme.display(
                        fontSize: 18,
                        color: GqColors.forestDeep,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            res.message,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: GqColors.ink,
              height: 1.45,
            ),
          ),
          if (res.xpAwardedNow > 0) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GqColors.mintWash,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: GqColors.mintBorder),
              ),
              child: Text(
                '+${res.xpAwardedNow} XP awarded  •  Total: ${res.newTotalXp} XP  •  Level ${res.newLevel}  •  Streak ${res.newStreak}d',
                style: GqTheme.mono(
                  fontSize: 12,
                  color: GqColors.emerald,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
          if (res.unlockedBadges.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GqColors.amberBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.workspace_premium_rounded,
                    color: GqColors.amber,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Unlocked Badge(s): ${res.unlockedBadges.map((b) => b.title).join(', ')}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: GqColors.amber,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (v != null) ...[
            const SizedBox(height: 18),
            const Text(
              'Detailed AI & Duplicate Signals',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
                color: GqColors.forestDeep,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _MetricBox(
                  'Activity Relevance',
                  '${(v.activityRelevanceScore * 100).round()}%',
                  v.activityRelevanceScore >= 0.65
                      ? GqColors.emerald
                      : GqColors.amber,
                ),
                _MetricBox(
                  'Visual Similarity',
                  '${(v.similarityScore * 100).round()}%',
                  v.similarityScore >= 0.86 ? GqColors.amber : GqColors.sky,
                ),
                _MetricBox(
                  'Exact Duplicate',
                  v.exactDuplicateFound ? 'YES' : 'NO',
                  v.exactDuplicateFound ? GqColors.danger : GqColors.emerald,
                ),
                _MetricBox(
                  'Similar Flag',
                  v.similarImageFound ? 'YES' : 'NO',
                  v.similarImageFound ? GqColors.amber : GqColors.emerald,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GqColors.paper,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: GqColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    v.reason,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: GqColors.inkMuted,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (v.similarSubmissionId != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        'Matched Submission ID: #${v.similarSubmissionId}',
                        style: GqTheme.mono(
                          fontSize: 11,
                          color: GqColors.danger,
                        ),
                      ),
                    ),
                  Text(
                    'SHA-256: ${v.sha256Hash}',
                    style: GqTheme.mono(
                      fontSize: 10,
                      color: GqColors.inkSubtle,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'pHash (dHash): ${v.perceptualHash}  •  Model: ${v.modelVersion}',
                    style: GqTheme.mono(
                      fontSize: 10,
                      color: GqColors.inkSubtle,
                    ),
                  ),
                ],
              ),
            ),
            if (labels.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final label in labels)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: GqColors.surfaceAlt,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        label,
                        style: GqTheme.mono(
                          fontSize: 10.5,
                          color: GqColors.forestMid,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: _submitting ? null : _uploadAndVerify,
                icon: const Icon(Icons.copy_rounded, size: 16),
                label: const Text('Re-submit Same Photo (Test Duplicate)'),
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _picked = null;
                    _lastResult = null;
                    _descCtrl.clear();
                  });
                },
                icon: const Icon(Icons.add_photo_alternate_rounded, size: 16),
                label: const Text('Upload New Photo'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSubmissions() {
    return GqSurfaceCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Your Recent Uploads & Verification History',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Spacer(),
              IconButton(
                onPressed: _load,
                tooltip: 'Refresh submissions',
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (!widget.isAuthenticated)
            const Text(
              'Sign in to view your uploaded activity photos, SHA-256 hashes, and duplicate verification results.',
              style: TextStyle(color: GqColors.inkMuted),
            )
          else if (_mySubmissions.isEmpty)
            const Text(
              'You have not uploaded any evidence photos yet. Select a challenge above and upload your first photo!',
              style: TextStyle(color: GqColors.inkMuted),
            )
          else
            for (final sd in _mySubmissions)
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
                      width: 96,
                      child: PrivateEvidenceImage(
                        submissionId: sd.submission.id!,
                        fallbackCategory: sd.challengeCategory,
                        fallbackIcon: 'eco',
                        height: 80,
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
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                '#${sd.submission.id} • ${sd.challengeTitle}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: GqColors.forestDeep,
                                ),
                              ),
                              StatusChip(status: sd.submission.status),
                              if (sd.submission.isFlaggedDuplicate)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: GqColors.dangerBg,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: const Text(
                                    'EXACT DUPLICATE',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: GqColors.danger,
                                    ),
                                  ),
                                ),
                              if (sd.submission.isFlaggedSimilar)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: GqColors.amberBg,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: const Text(
                                    'SIMILAR IMAGE',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: GqColors.amber,
                                    ),
                                  ),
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
                            const SizedBox(height: 5),
                            Text(
                              sd.verification!.reason,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: GqColors.inkMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Relevance: ${(sd.verification!.activityRelevanceScore * 100).round()}% • Similarity: ${(sd.verification!.similarityScore * 100).round()}% • pHash: ${sd.verification!.perceptualHash}',
                              style: GqTheme.mono(
                                fontSize: 10.5,
                                color: GqColors.inkSubtle,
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
      ),
    );
  }

  List<String> _decodeLabels(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final parsed = jsonDecode(raw);
      if (parsed is List) return parsed.map((e) => e.toString()).toList();
    } catch (_) {}
    return const [];
  }
}

class _PipelinePill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _PipelinePill(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: GqColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: GqColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: GqColors.emerald),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: GqColors.forestDeep,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportCheckPreview extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const _ReportCheckPreview(this.icon, this.title, this.description);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: GqColors.mintWash,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: GqColors.emerald),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                  color: GqColors.forestDeep,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: GqColors.inkMuted,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MetricBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MetricBox(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 128,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: GqTheme.mono(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: GqColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}
