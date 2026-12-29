import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_motion.dart';
import '../widgets/gq_widgets.dart';
import 'admin_screen.dart';
import 'analytics_screen.dart';
import 'auth_screen.dart';
import 'challenge_explorer_screen.dart';
import 'dashboard_screen.dart';
import 'landing_screen.dart';
import 'leaderboard_screen.dart';
import 'profile_screen.dart';
import 'upload_evidence_screen.dart';

enum GqTab {
  home,
  challenges,
  upload,
  leaderboard,
  analytics,
  dashboard,
  profile,
  admin,
  auth,
}

class GreenQuestAppShell extends StatefulWidget {
  const GreenQuestAppShell({super.key});

  @override
  State<GreenQuestAppShell> createState() => _GreenQuestAppShellState();
}

class _GreenQuestAppShellState extends State<GreenQuestAppShell> {
  GqTab _tab = GqTab.home;
  bool _isAuthenticated = false;
  bool _startAuthRegister = false;
  int? _uploadChallengeId;
  UserProfile? _profile;
  ChallengeWithStatusDto? _pendingChallenge;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_onAuthChanged);
    _isAuthenticated = client.auth.isAuthenticated;
    if (_isAuthenticated) {
      _refreshProfile();
    }
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_onAuthChanged);
    super.dispose();
  }

  void _onAuthChanged() {
    final authed = client.auth.isAuthenticated;
    if (!mounted) return;
    setState(() {
      _isAuthenticated = authed;
      if (!authed) {
        _profile = null;
        if (_tab == GqTab.dashboard ||
            _tab == GqTab.profile ||
            _tab == GqTab.admin) {
          _tab = GqTab.home;
        }
      }
    });
    if (authed) {
      _refreshProfile();
    }
  }

  Future<void> _refreshProfile() async {
    try {
      final overview = await client.gamification.getProfile();
      if (!mounted) return;
      setState(() => _profile = overview.profile);
    } catch (_) {
      // Profile sync will retry when user opens Dashboard/Profile.
    }
  }

  Future<void> _signOut() async {
    await client.auth.signOutDevice();
    if (!mounted) return;
    setState(() {
      _tab = GqTab.home;
      _profile = null;
    });
  }

  void _navigate(GqTab tab, {bool registerMode = false, int? challengeId}) {
    if ((tab == GqTab.dashboard ||
            tab == GqTab.profile ||
            tab == GqTab.admin) &&
        !_isAuthenticated) {
      setState(() {
        _startAuthRegister = registerMode;
        _tab = GqTab.auth;
      });
      return;
    }
    setState(() {
      if (tab == GqTab.auth) _startAuthRegister = registerMode;
      if (challengeId != null) _uploadChallengeId = challengeId;
      _tab = tab;
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 940;
    final isAdmin = _profile?.isAdmin ?? false;

    final disableMotion = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      appBar: _tab == GqTab.auth
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(68),
              child: _buildTopNav(isDesktop, isAdmin),
            ),
      body: AnimatedSwitcher(
        duration: disableMotion
            ? Duration.zero
            : const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, anim) {
          if (disableMotion) return child;
          return FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.015),
                end: Offset.zero,
              ).animate(anim),
              child: child,
            ),
          );
        },
        child: KeyedSubtree(
          key: ValueKey(_tab),
          child: _tab == GqTab.home || _tab == GqTab.auth
              ? _buildBody()
              : GqSoftBackdrop(child: _buildBody()),
        ),
      ),
      bottomNavigationBar: (!isDesktop && _tab != GqTab.auth)
          ? _buildBottomNav(isAdmin)
          : null,
    );
  }

  Widget _buildTopNav(bool isDesktop, bool isAdmin) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.78),
                GqColors.paper.withValues(alpha: 0.68),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.85),
                width: 1.2,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: GqColors.forestMid.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: SafeArea(
            bottom: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1280),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () => _navigate(GqTab.home),
                        borderRadius: BorderRadius.circular(10),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 4,
                          ),
                          child: GreenQuestLogo(size: 32),
                        ),
                      ),
                      if (isDesktop) ...[
                        const SizedBox(width: 28),
                        _NavButton(
                          'Home',
                          _tab == GqTab.home,
                          () => _navigate(GqTab.home),
                        ),
                        _NavButton(
                          'Challenges',
                          _tab == GqTab.challenges,
                          () => _navigate(GqTab.challenges),
                        ),
                        _NavButton(
                          'Upload Evidence',
                          _tab == GqTab.upload,
                          () => _navigate(GqTab.upload),
                        ),
                        _NavButton(
                          'Leaderboard',
                          _tab == GqTab.leaderboard,
                          () => _navigate(GqTab.leaderboard),
                        ),
                        _NavButton(
                          'Analytics',
                          _tab == GqTab.analytics,
                          () => _navigate(GqTab.analytics),
                        ),
                        if (_isAuthenticated)
                          _NavButton(
                            'Dashboard',
                            _tab == GqTab.dashboard,
                            () => _navigate(GqTab.dashboard),
                          ),
                        if (isAdmin)
                          _NavButton(
                            'Admin',
                            _tab == GqTab.admin,
                            () => _navigate(GqTab.admin),
                          ),
                      ],
                      const Spacer(),
                      if (_isAuthenticated) ...[
                        if (_profile != null && isDesktop) ...[
                          XpPill(xp: _profile!.totalXp),
                          const SizedBox(width: 10),
                        ],
                        InkWell(
                          onTap: () => _navigate(GqTab.profile),
                          borderRadius: BorderRadius.circular(999),
                          child: Row(
                            children: [
                              UserAvatar(
                                displayName: _profile?.displayName ?? 'Eco',
                                avatarUrl: _profile?.avatarUrl,
                                size: 34,
                              ),
                              if (isDesktop && _profile != null) ...[
                                const SizedBox(width: 8),
                                Text(
                                  _profile!.displayName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                    color: GqColors.forestDeep,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ] else ...[
                        if (isDesktop)
                          TextButton(
                            onPressed: () => _navigate(GqTab.auth),
                            child: const Text('Sign In'),
                          ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () =>
                              _navigate(GqTab.auth, registerMode: true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: GqColors.forestMid,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 11,
                            ),
                          ),
                          child: const Text('Create Account'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(bool isAdmin) {
    final destinations = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home_rounded),
        label: 'Home',
      ),
      const NavigationDestination(
        icon: Icon(Icons.explore_outlined),
        selectedIcon: Icon(Icons.explore_rounded),
        label: 'Quests',
      ),
      const NavigationDestination(
        icon: Icon(Icons.cloud_upload_outlined),
        selectedIcon: Icon(Icons.cloud_upload_rounded),
        label: 'Upload',
      ),
      const NavigationDestination(
        icon: Icon(Icons.leaderboard_outlined),
        selectedIcon: Icon(Icons.leaderboard_rounded),
        label: 'Ranks',
      ),
      if (_isAuthenticated)
        const NavigationDestination(
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard_rounded),
          label: 'Dash',
        )
      else
        const NavigationDestination(
          icon: Icon(Icons.bar_chart_outlined),
          selectedIcon: Icon(Icons.bar_chart_rounded),
          label: 'Stats',
        ),
      if (isAdmin)
        const NavigationDestination(
          icon: Icon(Icons.admin_panel_settings_outlined),
          selectedIcon: Icon(Icons.admin_panel_settings_rounded),
          label: 'Admin',
        ),
    ];

    final tabOrder = <GqTab>[
      GqTab.home,
      GqTab.challenges,
      GqTab.upload,
      GqTab.leaderboard,
      _isAuthenticated ? GqTab.dashboard : GqTab.analytics,
      if (isAdmin) GqTab.admin,
    ];
    final currentIndex = tabOrder.indexOf(_tab);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: NavigationBar(
          selectedIndex: currentIndex == -1 ? 0 : currentIndex,
          onDestinationSelected: (i) => _navigate(tabOrder[i]),
          backgroundColor: Colors.white.withValues(alpha: 0.76),
          indicatorColor: GqColors.mintWash,
          destinations: destinations,
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_tab) {
      case GqTab.home:
        return LandingScreen(
          isAuthenticated: _isAuthenticated,
          onExploreChallenges: () => _navigate(GqTab.challenges),
          onOpenUploadPortal: () => _navigate(GqTab.upload),
          onGetStarted: () => _navigate(
            _isAuthenticated ? GqTab.dashboard : GqTab.auth,
            registerMode: !_isAuthenticated,
          ),
          onOpenLeaderboard: () => _navigate(GqTab.leaderboard),
          onOpenAnalytics: () => _navigate(GqTab.analytics),
        );
      case GqTab.auth:
        return AuthScreen(
          startInRegisterMode: _startAuthRegister,
          onAuthenticated: () async {
            await _refreshProfile();
            if (!mounted) return;
            setState(() => _tab = GqTab.dashboard);
          },
          onBackToLanding: () => _navigate(GqTab.home),
        );
      case GqTab.dashboard:
        return DashboardScreen(
          onOpenLeaderboard: () => _navigate(GqTab.leaderboard),
          onOpenChallenges: () => _navigate(GqTab.challenges),
          onOpenUploadPortal: () => _navigate(GqTab.upload),
          onOpenProfile: () => _navigate(GqTab.profile),
          onSelectChallenge: (challenge) {
            setState(() {
              _pendingChallenge = challenge;
              _tab = GqTab.challenges;
            });
          },
        );
      case GqTab.upload:
        return UploadEvidenceScreen(
          isAuthenticated: _isAuthenticated,
          onRequireLogin: () => _navigate(GqTab.auth, registerMode: false),
          onRequireRegister: () => _navigate(GqTab.auth, registerMode: true),
          initialChallengeId: _uploadChallengeId,
          onSubmissionComplete: _refreshProfile,
        );
      case GqTab.challenges:
        return ChallengeExplorerScreen(
          isAuthenticated: _isAuthenticated,
          onRequireLogin: () => _navigate(GqTab.auth),
          initialChallenge: _pendingChallenge,
          onInitialChallengeHandled: () => _pendingChallenge = null,
        );
      case GqTab.leaderboard:
        return LeaderboardScreen(
          isAuthenticated: _isAuthenticated,
          onRequireLogin: () => _navigate(GqTab.auth),
        );
      case GqTab.analytics:
        return const AnalyticsScreen();
      case GqTab.profile:
        return ProfileScreen(
          onSignOut: _signOut,
          onProfileUpdated: _refreshProfile,
        );
      case GqTab.admin:
        return const AdminScreen();
    }
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavButton(this.label, this.active, this.onTap);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: AnimatedContainer(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              gradient: active
                  ? const LinearGradient(
                      colors: [GqColors.forestMid, GqColors.emeraldBright],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              borderRadius: BorderRadius.circular(999),
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: GqColors.emeraldBright.withValues(alpha: 0.28),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Text(
              label,
              style: TextStyle(
                color: active ? Colors.white : GqColors.inkMuted,
                fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                fontSize: 13.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
