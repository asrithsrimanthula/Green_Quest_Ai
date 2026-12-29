import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/achievement_carousel.dart';
import '../widgets/gq_widgets.dart';
import '../widgets/landing_motion.dart';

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
  final ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0;

  List<PublicAchievementDto> _achievements = [];
  List<LeaderboardRowDto> _leaderboard = [];
  List<ChallengeCategory> _categories = [];
  Map<String, int> _stats = {};
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _load();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final next = _scrollController.offset.clamp(0.0, 1200.0);
    if ((next - _scrollOffset).abs() >= 1.0) {
      setState(() => _scrollOffset = next);
    }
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
    final showBubbles = width >= 1020;

    return ColoredBox(
      color: LandingPalette.offWhite,
      child: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildHero(context, isWide, showBubbles),
            if (_error != null)
              Container(
                width: double.infinity,
                color: GqColors.amberBg,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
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
            _buildHowItWorks(context),
            ScrollReveal(
              scrollController: _scrollController,
              child: AchievementCarouselSection(
                items: _achievements,
                loading: _loading,
                onExploreChallenges: widget.onExploreChallenges,
              ),
            ),
            _buildCategories(context),
            _buildBenefitsAndLeaderboard(context, isWide),
            _buildAbout(context),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context, bool isWide, bool showBubbles) {
    final heroContent = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1220),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            isWide ? 62 : 44,
            24,
            isWide ? 108 : 96,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // Floating frosted-glass environmental icon bubbles
              if (showBubbles) ...[
                Positioned(
                  left: isWide ? 48 : 4,
                  top: 34,
                  child: FloatingEcoBubble(
                    icon: Icons.recycling_rounded,
                    iconColor: LandingPalette.freshGreen,
                    size: isWide ? 68 : 54,
                    phaseOffset: 0.0,
                    scrollOffset: _scrollOffset,
                    parallaxFactor: 0.08,
                  ),
                ),
                Positioned(
                  left: isWide ? 128 : 26,
                  bottom: isWide ? 122 : 148,
                  child: FloatingEcoBubble(
                    icon: Icons.spa_rounded,
                    iconColor: const Color(0xFF15803D),
                    size: isWide ? 60 : 48,
                    phaseOffset: 0.35,
                    scrollOffset: _scrollOffset,
                    parallaxFactor: 0.12,
                  ),
                ),
                Positioned(
                  right: isWide ? 72 : 10,
                  top: 16,
                  child: FloatingEcoBubble(
                    icon: Icons.public_rounded,
                    iconColor: const Color(0xFF0284C7),
                    size: isWide ? 70 : 54,
                    phaseOffset: 0.55,
                    scrollOffset: _scrollOffset,
                    parallaxFactor: 0.09,
                  ),
                ),
                Positioned(
                  right: isWide ? 24 : 2,
                  bottom: isWide ? 132 : 152,
                  child: FloatingEcoBubble(
                    icon: Icons.park_rounded,
                    iconColor: LandingPalette.forestGreen,
                    size: isWide ? 62 : 50,
                    phaseOffset: 0.80,
                    scrollOffset: _scrollOffset,
                    parallaxFactor: 0.13,
                  ),
                ),
              ],
              // Main centered hero typography, CTAs & glassmorphic stats bar
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  HeroEntrance(
                    delay: const Duration(milliseconds: 60),
                    offsetY: 18,
                    child: _buildEyebrowBanner(),
                  ),
                  const SizedBox(height: 18),
                  HeroEntrance(
                    delay: const Duration(milliseconds: 160),
                    offsetY: 28,
                    child: _buildBrandWordmark(isWide),
                  ),
                  const SizedBox(height: 8),
                  HeroEntrance(
                    delay: const Duration(milliseconds: 280),
                    offsetY: 24,
                    child: Text(
                      'Build a Sustainable Future',
                      textAlign: TextAlign.center,
                      style: GqTheme.display(
                        fontSize: isWide ? 36 : 24,
                        color: LandingPalette.darkGreen,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.6,
                        height: 1.15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  HeroEntrance(
                    delay: const Duration(milliseconds: 380),
                    offsetY: 18,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 580),
                      child: Text(
                        'Take action. Earn rewards. Make an impact.\nComplete AI-verified eco-challenges and climb the leaderboard for a greener planet.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isWide ? 16 : 14.5,
                          color: LandingPalette.darkGreen.withValues(
                            alpha: 0.86,
                          ),
                          fontWeight: FontWeight.w600,
                          height: 1.55,
                          shadows: const [
                            Shadow(
                              color: Color(0x99FFFFFF),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  HeroEntrance(
                    delay: const Duration(milliseconds: 480),
                    offsetY: 20,
                    child: Wrap(
                      spacing: 14,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        GlowingCtaButton(
                          onPressed: widget.onGetStarted,
                          icon: widget.isAuthenticated
                              ? Icons.dashboard_rounded
                              : Icons.eco_rounded,
                          label: widget.isAuthenticated
                              ? 'Open Dashboard'
                              : 'Start Your Journey',
                          trailingIcon: Icons.arrow_forward_rounded,
                          primary: true,
                        ),
                        GlowingCtaButton(
                          onPressed: widget.onExploreChallenges,
                          icon: Icons.explore_rounded,
                          label: 'Explore Challenges',
                          primary: false,
                        ),
                        GlowingCtaButton(
                          onPressed: widget.onOpenUploadPortal,
                          icon: Icons.cloud_upload_rounded,
                          label: 'Upload Evidence',
                          primary: false,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: isWide ? 48 : 34),
                  HeroEntrance(
                    delay: const Duration(milliseconds: 600),
                    offsetY: 22,
                    child: _buildGlassStatsBar(isWide),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    return HeroLandscapeBackdrop(
      scrollOffset: _scrollOffset,
      hasWaveBottom: true,
      child: heroContent,
    );
  }

  Widget _buildEyebrowBanner() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 1.5,
          color: LandingPalette.forestGreen.withValues(alpha: 0.35),
        ),
        const SizedBox(width: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFDCFCE7).withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.9),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: LandingPalette.forestGreen.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.eco_rounded,
                    size: 14,
                    color: LandingPalette.forestGreen,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'A Greener Tomorrow Together',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: LandingPalette.forestGreen,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 28,
          height: 1.5,
          color: LandingPalette.forestGreen.withValues(alpha: 0.35),
        ),
      ],
    );
  }

  Widget _buildBrandWordmark(bool isWide) {
    final fontSize = isWide ? 68.0 : 42.0;
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: isWide ? 14 : 9,
      children: [
        Text(
          'GreenQuest',
          style:
              GqTheme.display(
                fontSize: fontSize,
                color: LandingPalette.darkGreen,
                fontWeight: FontWeight.w800,
                height: 1.0,
                letterSpacing: -1.8,
              ).copyWith(
                shadows: const [
                  Shadow(color: Color(0xAAFFFFFF), blurRadius: 18),
                ],
              ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Text(
              'AI',
              style:
                  GqTheme.display(
                    fontSize: fontSize,
                    color: LandingPalette.freshGreen,
                    fontWeight: FontWeight.w900,
                    height: 1.0,
                    letterSpacing: -1.5,
                  ).copyWith(
                    shadows: const [
                      Shadow(color: Color(0xBBFFFFFF), blurRadius: 18),
                    ],
                  ),
            ),
            Positioned(
              right: isWide ? -10 : -7,
              top: isWide ? -12 : -8,
              child: Transform.rotate(
                angle: 0.28,
                child: Icon(
                  Icons.eco_rounded,
                  size: isWide ? 28 : 19,
                  color: LandingPalette.lime,
                  shadows: const [
                    Shadow(color: Color(0x6614532D), blurRadius: 6),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGlassStatsBar(bool isWide) {
    final metrics = [
      (
        Icons.eco_rounded,
        LandingPalette.freshGreen,
        _stats['activeChallenges'] ?? 12,
        '+',
        'Eco Challenges',
      ),
      (
        Icons.category_rounded,
        const Color(0xFFD97706),
        _stats['categories'] ?? 8,
        '',
        'Action Categories',
      ),
      (
        Icons.verified_rounded,
        LandingPalette.forestGreen,
        _stats['approvedActions'] ?? 0,
        '',
        'Approved Actions',
      ),
      (
        Icons.groups_rounded,
        const Color(0xFF0284C7),
        _stats['participants'] ?? 0,
        '',
        'Participants',
      ),
    ];

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 880),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 28 : 18,
              vertical: isWide ? 20 : 16,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.80),
                  Colors.white.withValues(alpha: 0.60),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.92),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: LandingPalette.darkGreen.withValues(alpha: 0.14),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wideRow = constraints.maxWidth >= 600;
                if (wideRow) {
                  return Row(
                    children: [
                      for (var i = 0; i < metrics.length; i++) ...[
                        Expanded(
                          child: _GlassStatItem(
                            icon: metrics[i].$1,
                            color: metrics[i].$2,
                            value: metrics[i].$3,
                            suffix: metrics[i].$4,
                            label: metrics[i].$5,
                          ),
                        ),
                        if (i < metrics.length - 1)
                          Container(
                            width: 1,
                            height: 40,
                            color: LandingPalette.darkGreen.withValues(
                              alpha: 0.12,
                            ),
                          ),
                      ],
                    ],
                  );
                }
                return Wrap(
                  spacing: 12,
                  runSpacing: 16,
                  alignment: WrapAlignment.spaceEvenly,
                  children: [
                    for (final m in metrics)
                      SizedBox(
                        width: (constraints.maxWidth - 20) / 2,
                        child: _GlassStatItem(
                          icon: m.$1,
                          color: m.$2,
                          value: m.$3,
                          suffix: m.$4,
                          label: m.$5,
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHowItWorks(BuildContext context) {
    final steps = [
      (
        '1',
        'Take Challenges',
        'Apply for real-world sustainability quests across 8 categories (Easy 50 XP to Expert 500 XP).',
        Icons.eco_rounded,
        LandingPalette.freshGreen,
      ),
      (
        '2',
        'Upload & Verify',
        'Upload a fresh photo of your action. AI checks SHA-256 duplicates, similarity, and visual cues.',
        Icons.auto_awesome_rounded,
        const Color(0xFF0284C7),
      ),
      (
        '3',
        'Earn Rewards',
        'Get server-verified XP, unlock milestone badges, build streaks, and climb leaderboards.',
        Icons.emoji_events_rounded,
        const Color(0xFFD97706),
      ),
      (
        '4',
        'Make an Impact',
        'Turn everyday eco-habits into verified community progress and inspire peers around you.',
        Icons.public_rounded,
        LandingPalette.forestGreen,
      ),
    ];

    return Container(
      width: double.infinity,
      color: LandingPalette.offWhite,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 34, 24, 62),
            child: Column(
              children: [
                ScrollReveal(
                  scrollController: _scrollController,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.eco_rounded,
                              size: 13,
                              color: LandingPalette.forestGreen,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'How It Works',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: LandingPalette.forestGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Simple Steps. ',
                              style: GqTheme.display(
                                fontSize: 34,
                                color: LandingPalette.darkGreen,
                              ),
                            ),
                            TextSpan(
                              text: 'Big Impact.',
                              style: GqTheme.display(
                                fontSize: 34,
                                color: LandingPalette.freshGreen,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 580),
                        child: const Text(
                          'Designed for sustained habit building — fair, transparent, and resistant to duplicate submissions.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.5,
                            color: GqColors.inkMuted,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 920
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
                        for (var i = 0; i < steps.length; i++)
                          SizedBox(
                            width: itemWidth,
                            child: ScrollReveal(
                              scrollController: _scrollController,
                              delay: Duration(milliseconds: i * 95),
                              child: HoverLiftCard(
                                onTap: i == 0
                                    ? widget.onExploreChallenges
                                    : i == 1
                                    ? widget.onOpenUploadPortal
                                    : i == 2
                                    ? widget.onOpenLeaderboard
                                    : widget.onGetStarted,
                                padding: const EdgeInsets.all(22),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 30,
                                          height: 30,
                                          decoration: const BoxDecoration(
                                            color: LandingPalette.freshGreen,
                                            shape: BoxShape.circle,
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            steps[i].$1,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: steps[i].$5.withValues(
                                              alpha: 0.12,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                          ),
                                          child: Icon(
                                            steps[i].$4,
                                            color: steps[i].$5,
                                            size: 24,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      steps[i].$2,
                                      style: GqTheme.display(
                                        fontSize: 18,
                                        color: LandingPalette.darkGreen,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      steps[i].$3,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodyMedium,
                                    ),
                                  ],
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
        ),
      ),
    );
  }

  Widget _buildCategories(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFEEF4EC), LandingPalette.offWhite],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ScrollReveal(
                  scrollController: _scrollController,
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
                          icon: const Icon(
                            Icons.arrow_forward_rounded,
                            size: 17,
                          ),
                          label: const Text('Browse All'),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: const [
                          _XpTierPill('Easy', '50 XP', Color(0xFF15803D)),
                          _XpTierPill('Medium', '100 XP', Color(0xFFD97706)),
                          _XpTierPill('Hard', '200 XP', Color(0xFFEA580C)),
                          _XpTierPill('Expert', '500 XP', Color(0xFF7C3AED)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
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
                        for (var i = 0; i < displayCats.length; i++)
                          SizedBox(
                            width: w,
                            child: ScrollReveal(
                              scrollController: _scrollController,
                              delay: Duration(milliseconds: (i % 4) * 75),
                              child: HoverLiftCard(
                                onTap: widget.onExploreChallenges,
                                padding: const EdgeInsets.all(18),
                                borderRadius: 18,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(11),
                                      decoration: BoxDecoration(
                                        color: GqColors.fromHex(
                                          displayCats[i].colorHex,
                                        ).withValues(alpha: 0.13),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(
                                        GqColors.iconFromName(
                                          displayCats[i].iconName,
                                        ),
                                        color: GqColors.fromHex(
                                          displayCats[i].colorHex,
                                        ),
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
                                            displayCats[i].name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              fontSize: 14.5,
                                              color: LandingPalette.darkGreen,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            displayCats[i].description,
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
        ScrollReveal(
          scrollController: _scrollController,
          delay: const Duration(milliseconds: 60),
          child: const _BenefitTile(
            Icons.local_fire_department_rounded,
            'Streaks & Weekly Quests',
            'Keep daily momentum alive with streak tracking, weekly/monthly goals, and milestone badges.',
          ),
        ),
        const SizedBox(height: 12),
        ScrollReveal(
          scrollController: _scrollController,
          delay: const Duration(milliseconds: 140),
          child: const _BenefitTile(
            Icons.verified_user_rounded,
            'Honest, Anti-Fraud Verification',
            'SHA-256 and perceptual similarity prevent repeat XP while routing borderline cases fairly to human reviewers.',
          ),
        ),
        const SizedBox(height: 12),
        ScrollReveal(
          scrollController: _scrollController,
          delay: const Duration(milliseconds: 220),
          child: const _BenefitTile(
            Icons.privacy_tip_rounded,
            'Privacy-First by Default',
            'You choose whether approved photos and profile stats appear publicly. Emails and private uploads stay protected.',
          ),
        ),
        const SizedBox(height: 12),
        ScrollReveal(
          scrollController: _scrollController,
          delay: const Duration(milliseconds: 300),
          child: const _BenefitTile(
            Icons.analytics_rounded,
            'Evidence-Based Analytics',
            'We report actual verified submissions and participation trends — never fabricated XP-to-CO2 conversions.',
          ),
        ),
      ],
    );

    final lbCard = ScrollReveal(
      scrollController: _scrollController,
      delay: const Duration(milliseconds: 160),
      child: HoverLiftCard(
        padding: const EdgeInsets.all(24),
        borderRadius: 22,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: Color(0xFFD97706),
                  size: 22,
                ),
                const SizedBox(width: 8),
                Text(
                  'Leaderboard Preview',
                  style: GqTheme.display(
                    fontSize: 20,
                    color: LandingPalette.darkGreen,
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
                    color: row.rank == 1
                        ? GqColors.mintWash
                        : LandingPalette.offWhite,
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
                                ? LandingPalette.forestGreen
                                : GqColors.inkMuted,
                          ),
                        ),
                      ),
                      UserAvatar(
                        displayName: row.displayName,
                        avatarUrl: row.avatarUrl,
                        size: 34,
                      ),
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
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Color(0xFFECFDF5)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 64),
      child: ScrollReveal(
        scrollController: _scrollController,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Text(
                    'ABOUT GREENQUEST AI',
                    style: GqTheme.mono(
                      fontSize: 11,
                      color: LandingPalette.forestGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Building Sustained Civic Responsibility Through Gamified Action',
                    textAlign: TextAlign.center,
                    style: GqTheme.display(
                      fontSize: 30,
                      color: LandingPalette.darkGreen,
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
                  const SizedBox(height: 26),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      GlowingCtaButton(
                        onPressed: widget.onGetStarted,
                        icon: Icons.rocket_launch_rounded,
                        label: widget.isAuthenticated
                            ? 'Go to Dashboard'
                            : 'Start Your Green Journey',
                        trailingIcon: Icons.arrow_forward_rounded,
                        primary: true,
                      ),
                      GlowingCtaButton(
                        onPressed: widget.onOpenAnalytics,
                        icon: Icons.bar_chart_rounded,
                        label: 'View Verified Analytics',
                        primary: false,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      width: double.infinity,
      color: LandingPalette.darkGreen,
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
              Wrap(
                spacing: 16,
                runSpacing: 6,
                alignment: WrapAlignment.spaceBetween,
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

class _GlassStatItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final int value;
  final String suffix;
  final String label;

  const _GlassStatItem({
    required this.icon,
    required this.color,
    required this.value,
    required this.suffix,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(width: 11),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedStatCounter(
                value: value,
                suffix: suffix,
                style: GqTheme.display(
                  fontSize: 22,
                  color: LandingPalette.darkGreen,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  height: 1.05,
                ),
              ),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  color: LandingPalette.darkGreen.withValues(alpha: 0.72),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _XpTierPill extends StatelessWidget {
  final String label;
  final String xp;
  final Color color;
  const _XpTierPill(this.label, this.xp, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            '$label • $xp',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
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
    return HoverLiftCard(
      padding: const EdgeInsets.all(16),
      borderRadius: 18,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: LandingPalette.forestGreen, size: 20),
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
                    color: LandingPalette.darkGreen,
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
        foregroundColor: Colors.white.withValues(alpha: 0.84),
      ),
      child: Text(label),
    );
  }
}
