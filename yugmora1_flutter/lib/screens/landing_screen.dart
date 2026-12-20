// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/achievement_carousel.dart';
import '../widgets/gq_widgets.dart';

class LandingScreen extends StatefulWidget {
  final bool isAuthenticated;
  final VoidCallback onExploreChallenges;
  final VoidCallback onOpenUploadPortal;
  final VoidCallback onGetStarted;
  final VoidCallback onOpenLeaderboard;
  final VoidCallback onOpenAnalytics;

  const LandingScreen({
    super.key,
    required this.isAuthenticated,
    required this.onExploreChallenges,
    required this.onOpenUploadPortal,
    required this.onGetStarted,
    required this.onOpenLeaderboard,
    required this.onOpenAnalytics,
  });

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  List<PublicAchievementDto> _achievements = [];
  List<LeaderboardRowDto> _leaderboard = [];
  List<ChallengeCategory> _categories = [];
  Map<String, int> _stats = {};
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
        client.publicShowcase.getApprovedAchievements(limit: 16, offset: 0),
        client.publicShowcase.getPublicLeaderboardPreview(limit: 5),
        client.challenge.listCategories(),
        client.publicShowcase.getPublicStats(),
      ]);
      if (!mounted) return;
      setState(() {
        _achievements = results[0] as List<PublicAchievementDto>;
        _leaderboard = results[1] as List<LeaderboardRowDto>;
        _categories = results[2] as List<ChallengeCategory>;
        _stats = results[3] as Map<String, int>;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error =
            'Live backend data is temporarily unavailable. Apply pending migrations or check server connection.';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 940;

    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHero(context, isWide),
          if (_error != null)
            Container(
              width: double.infinity,
              color: GqColors.amberBg,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Center(
                child: Text(
                  _error!,
                  style: const TextStyle(
                    color: GqColors.amber,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          AchievementCarouselSection(
            items: _achievements,
            loading: _loading,
            onExploreChallenges: widget.onExploreChallenges,
          ),
          _buildHowItWorks(context),
          _buildCategories(context),
          _buildBenefitsAndLeaderboard(context, isWide),
          _buildAbout(context),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context, bool isWide) {
    final content = Column(
      crossAxisAlignment: isWide
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: GqColors.sproutLime.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: GqColors.sproutLime.withValues(alpha: 0.4),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                size: 14,
                color: GqColors.sproutLime,
              ),
              const SizedBox(width: 6),
              Text(
                'AI-VERIFIED CIVIC ACTION • SERVERPOD + POSTGRESQL',
                style: GqTheme.mono(
                  fontSize: 10.5,
                  color: GqColors.sproutLime,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Solve Challenges.\nEarn Rewards.\nSave Our Planet.',
          textAlign: isWide ? TextAlign.left : TextAlign.center,
          style: GqTheme.display(
            fontSize: isWide ? 56 : 38,
            color: Colors.white,
            height: 1.05,
            letterSpacing: -1.4,
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'GreenQuest AI turns everyday sustainability into an engaging, LeetCode-style platform for real-world action. Complete verified eco-challenges, earn server-secured XP, unlock badges, maintain streaks, and climb campus & global leaderboards.',
            textAlign: isWide ? TextAlign.left : TextAlign.center,
            style: TextStyle(
              fontSize: 15.5,
              color: Colors.white.withValues(alpha: 0.84),
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          alignment: isWide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: widget.onExploreChallenges,
              style: ElevatedButton.styleFrom(
                backgroundColor: GqColors.sproutLime,
                foregroundColor: GqColors.forestDeep,
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 16,
                ),
              ),
              icon: const Icon(Icons.explore_rounded, size: 19),
              label: const Text('Explore Challenges'),
            ),
            ElevatedButton.icon(
              onPressed: widget.onOpenUploadPortal,
              style: ElevatedButton.styleFrom(
                backgroundColor: GqColors.emeraldBright,
                foregroundColor: GqColors.forestDeep,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
              ),
              icon: const Icon(Icons.cloud_upload_rounded, size: 19),
              label: const Text('Upload Evidence'),
            ),
            OutlinedButton.icon(
              onPressed: widget.onGetStarted,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white.withValues(alpha: 0.38)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
              ),
              icon: Icon(
                widget.isAuthenticated
                    ? Icons.dashboard_rounded
                    : Icons.person_add_alt_1_rounded,
                size: 18,
              ),
              label: Text(
                widget.isAuthenticated
                    ? 'Open Dashboard'
                    : 'Get Started / Register',
              ),
            ),
          ],
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 28,
          runSpacing: 16,
          alignment: isWide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            _HeroMetric(
              value: '${_stats['activeChallenges'] ?? 12}+',
              label: 'Eco Challenges',
            ),
            _HeroMetric(
              value: '${_stats['categories'] ?? 8}',
              label: 'Action Categories',
            ),
            _HeroMetric(
              value: '${_stats['approvedActions'] ?? 0}',
              label: 'Approved Actions',
            ),
            _HeroMetric(
              value: '${_stats['participants'] ?? 0}',
              label: 'Participants',
            ),
          ],
        ),
      ],
    );

    final heroPanel = Container(
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: GqColors.sproutLime.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.shield_rounded,
                  color: GqColors.sproutLime,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Trustworthy AI Pipeline',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'SHA-256 • Perceptual Hash • Visual Signals',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _DifficultyRow('Easy', '50 XP', GqColors.emeraldBright),
          const SizedBox(height: 10),
          _DifficultyRow('Medium', '100 XP', const Color(0xFFFBBF24)),
          const SizedBox(height: 10),
          _DifficultyRow('Hard', '200 XP', const Color(0xFFFB923C)),
          const SizedBox(height: 10),
          _DifficultyRow('Expert', '500 XP', const Color(0xFFC4B5FD)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: GqColors.forestDeep.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.lock_rounded,
                  color: GqColors.sproutLime,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'All XP rewards are calculated & locked server-side inside PostgreSQL transactions.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [GqColors.forestDeep, GqColors.forestMid, Color(0xFF155E43)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -120,
            top: -120,
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: GqColors.sproutLime.withValues(alpha: 0.08),
              ),
            ),
          ),
          Positioned(
            left: -80,
            bottom: -140,
            child: Container(
              width: 340,
              height: 340,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: GqColors.emeraldBright.withValues(alpha: 0.08),
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: isWide ? 78 : 52,
                ),
                child: isWide
                    ? Row(
                        children: [
                          Expanded(flex: 6, child: content),
                          const SizedBox(width: 48),
                          Expanded(
                            flex: 4,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: heroPanel,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          content,
                          const SizedBox(height: 38),
                          heroPanel,
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHowItWorks(BuildContext context) {
    final steps = [
      (
        '01',
        'Choose a Challenge',
        'Filter 8 real-world categories by difficulty (Easy to Expert), time, and XP reward.',
        Icons.explore_rounded,
      ),
      (
        '02',
        'Take Real Action',
        'Plant saplings, segregate waste, clean public spaces, conserve water, or lead awareness drives.',
        Icons.volunteer_activism_rounded,
      ),
      (
        '03',
        'Upload & AI Check',
        'Our Python AI service checks SHA-256 duplicates, perceptual similarity, and visual relevance cues.',
        Icons.auto_awesome_rounded,
      ),
      (
        '04',
        'Earn XP & Climb',
        'Approved submissions grant server-verified XP, streak credit, badges, and live leaderboard rank.',
        Icons.emoji_events_rounded,
      ),
    ];

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1220),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                eyebrow: 'How It Works',
                title: 'From Real-World Action to Verified Civic Impact',
                subtitle:
                    'Designed for sustained habit building — fair, transparent, and resistant to duplicate submissions.',
              ),
              const SizedBox(height: 30),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cols = constraints.maxWidth >= 900
                      ? 4
                      : constraints.maxWidth >= 560
                      ? 2
                      : 1;
                  final itemWidth =
                      (constraints.maxWidth - (cols - 1) * 18) / cols;
                  return Wrap(
                    spacing: 18,
                    runSpacing: 18,
                    children: [
                      for (final s in steps)
                        SizedBox(
                          width: itemWidth,
                          child: GqSurfaceCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: GqColors.mintWash,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        s.$4,
                                        color: GqColors.emerald,
                                        size: 22,
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      s.$1,
                                      style: GqTheme.mono(
                                        fontSize: 16,
                                        color: GqColors.emerald.withValues(
                                          alpha: 0.55,
                                        ),
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  s.$2,
                                  style: GqTheme.display(
                                    fontSize: 18,
                                    color: GqColors.forestDeep,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  s.$3,
                                  style: Theme.of(context).textTheme.bodyMedium,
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
      ),
    );
  }

  Widget _buildCategories(BuildContext context) {
    return Container(
      width: double.infinity,
      color: GqColors.surfaceAlt,
      padding: const EdgeInsets.symmetric(vertical: 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  eyebrow: 'Challenge Categories',
                  title: '8 Tracks of Environmental Action',
                  subtitle:
                      'Pick the cause closest to your neighborhood, campus, or daily routine.',
                  trailing: TextButton.icon(
                    onPressed: widget.onExploreChallenges,
                    icon: const Icon(Icons.arrow_forward_rounded, size: 17),
                    label: const Text('Browse All'),
                  ),
                ),
                const SizedBox(height: 28),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 960
                        ? 4
                        : constraints.maxWidth >= 560
                        ? 2
                        : 1;
                    final w = (constraints.maxWidth - (cols - 1) * 16) / cols;
                    final displayCats = _categories;
                    if (displayCats.isEmpty) {
                      return const Text(
                        'Challenge categories will load automatically once the database migration is applied.',
                      );
                    }
                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        for (final cat in displayCats)
                          SizedBox(
                            width: w,
                            child: GqSurfaceCard(
                              onTap: widget.onExploreChallenges,
                              padding: const EdgeInsets.all(18),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(11),
                                    decoration: BoxDecoration(
                                      color: GqColors.fromHex(
                                        cat.colorHex,
                                      ).withValues(alpha: 0.13),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      GqColors.iconFromName(cat.iconName),
                                      color: GqColors.fromHex(cat.colorHex),
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          cat.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14.5,
                                            color: GqColors.forestDeep,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          cat.description,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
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
        ),
      ),
    );
  }

  Widget _buildBenefitsAndLeaderboard(BuildContext context, bool isWide) {
    final benefits = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Why GreenQuest AI',
          title: 'Sustained Habits, Not One-Off Drives',
        ),
        const SizedBox(height: 20),
        _BenefitTile(
          Icons.local_fire_department_rounded,
          'Streaks & Weekly Quests',
          'Keep daily momentum alive with streak tracking, weekly/monthly goals, and milestone badges.',
        ),
        const SizedBox(height: 12),
        _BenefitTile(
          Icons.verified_user_rounded,
          'Honest, Anti-Fraud Verification',
          'SHA-256 and perceptual similarity prevent repeat XP while routing borderline cases fairly to human reviewers.',
        ),
        const SizedBox(height: 12),
        _BenefitTile(
          Icons.privacy_tip_rounded,
          'Privacy-First by Default',
          'You choose whether approved photos and profile stats appear publicly. Emails and private uploads stay protected.',
        ),
        const SizedBox(height: 12),
        _BenefitTile(
          Icons.analytics_rounded,
          'Evidence-Based Analytics',
          'We report actual verified submissions and participation trends — never fabricated XP-to-CO2 conversions.',
        ),
      ],
    );

    final lbCard = GqSurfaceCard(
      padding: const EdgeInsets.all(24),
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
                style: GqTheme.display(
                  fontSize: 20,
                  color: GqColors.forestDeep,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: widget.onOpenLeaderboard,
                child: const Text('Full Board'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (_leaderboard.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Column(
                  children: [
                    const Icon(
                      Icons.leaderboard_rounded,
                      size: 36,
                      color: GqColors.inkSubtle,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'No ranked members yet.',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: GqColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Register and complete a verified challenge to claim #1!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: GqColors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      onPressed: widget.onGetStarted,
                      child: const Text('Join Now'),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final row in _leaderboard) ...[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: row.rank == 1 ? GqColors.mintWash : GqColors.paper,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: row.rank == 1
                        ? GqColors.mintBorder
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
                          color: row.rank == 1
                              ? GqColors.emerald
                              : GqColors.inkMuted,
                        ),
                      ),
                    ),
                    UserAvatar(displayName: row.displayName, size: 32),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            row.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                              color: GqColors.ink,
                            ),
                          ),
                          Text(
                            'Level ${row.level}${row.college != null ? ' • ${row.college}' : ''}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: GqColors.inkSubtle,
                            ),
                          ),
                        ],
                      ),
                    ),
                    XpPill(xp: row.xp),
                  ],
                ),
              ),
            ],
        ],
      ),
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1220),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: benefits),
                    const SizedBox(width: 36),
                    Expanded(flex: 5, child: lbCard),
                  ],
                )
              : Column(
                  children: [
                    benefits,
                    const SizedBox(height: 28),
                    lbCard,
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildAbout(BuildContext context) {
    return Container(
      width: double.infinity,
      color: GqColors.surface,
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Text(
                  'ABOUT GREENQUEST AI',
                  style: GqTheme.mono(
                    fontSize: 11,
                    color: GqColors.emerald,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Building Sustained Civic Responsibility Through Gamified Action',
                  textAlign: TextAlign.center,
                  style: GqTheme.display(
                    fontSize: 30,
                    color: GqColors.forestDeep,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'GreenQuest AI combines a Serverpod + PostgreSQL backend, a Flutter responsive web experience, and a Python image-verification microservice (SHA-256 exact duplicate detection, 64-bit dHash perceptual hashing, visual embeddings, and explainable category relevance cues) to turn sustainability commitments into verifiable community achievements.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: GqColors.inkMuted,
                    height: 1.65,
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: widget.onGetStarted,
                      icon: const Icon(Icons.rocket_launch_rounded, size: 18),
                      label: Text(
                        widget.isAuthenticated
                            ? 'Go to Dashboard'
                            : 'Start Your Green Journey',
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: widget.onOpenAnalytics,
                      icon: const Icon(Icons.bar_chart_rounded, size: 18),
                      label: const Text('View Verified Analytics'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      width: double.infinity,
      color: GqColors.forestDeep,
      padding: const EdgeInsets.symmetric(vertical: 42, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Column(
            children: [
              Wrap(
                spacing: 32,
                runSpacing: 20,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 340,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const GreenQuestLogo(darkBackground: true, size: 32),
                        const SizedBox(height: 12),
                        Text(
                          'Solve Challenges. Earn Rewards. Save Our Planet.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.78),
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Wrap(
                    spacing: 20,
                    runSpacing: 8,
                    children: [
                      _FooterLink('Challenges', widget.onExploreChallenges),
                      _FooterLink('Leaderboard', widget.onOpenLeaderboard),
                      _FooterLink('Analytics', widget.onOpenAnalytics),
                      _FooterLink('Get Started', widget.onGetStarted),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Divider(color: Colors.white.withValues(alpha: 0.14)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '© 2026 GreenQuest AI • Powered by Serverpod & PostgreSQL',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.62),
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    'hello@greenquest-ai.local',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.62),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroMetric extends StatelessWidget {
  final String value;
  final String label;
  const _HeroMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: GqTheme.mono(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: GqColors.sproutLime,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withValues(alpha: 0.74),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _DifficultyRow extends StatelessWidget {
  final String label;
  final String xp;
  final Color color;
  const _DifficultyRow(this.label, this.xp, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13.5,
            ),
          ),
          const Spacer(),
          Text(
            xp,
            style: GqTheme.mono(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _BenefitTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  const _BenefitTile(this.icon, this.title, this.body);

  @override
  Widget build(BuildContext context) {
    return GqSurfaceCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: GqColors.mintWash,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: GqColors.emerald, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                    color: GqColors.forestDeep,
                  ),
                ),
                const SizedBox(height: 3),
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
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _FooterLink(this.label, this.onTap);

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: Colors.white.withValues(alpha: 0.82),
      ),
      child: Text(label),
    );
  }
}
