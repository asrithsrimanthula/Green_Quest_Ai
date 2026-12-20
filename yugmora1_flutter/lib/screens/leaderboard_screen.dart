import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_widgets.dart';

class LeaderboardScreen extends StatefulWidget {
  final bool isAuthenticated;
  final VoidCallback onRequireLogin;

  const LeaderboardScreen({
    super.key,
    required this.isAuthenticated,
    required this.onRequireLogin,
  });

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final TextEditingController _friendCtrl = TextEditingController();
  LeaderboardScope _scope = LeaderboardScope.global;
  LeaderboardPeriod _period = LeaderboardPeriod.allTime;
  List<LeaderboardRowDto> _rows = [];
  bool _loading = true;
  String? _error;
  StreamSubscription<TimeSeriesPointDto>? _liveSub;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    _load();
    _connectLiveUpdates();
  }

  void _connectLiveUpdates() {
    if (!widget.isAuthenticated) return;
    try {
      _liveSub = client.gamification.leaderboardUpdates().listen(
        (_) => _load(silent: true),
        onError: (_) {},
      );
    } catch (_) {
      // Fall back to reliable periodic refresh.
    }
    _pollTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _load(silent: true),
    );
  }

  @override
  void dispose() {
    _liveSub?.cancel();
    _pollTimer?.cancel();
    _searchCtrl.dispose();
    _friendCtrl.dispose();
    super.dispose();
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      List<LeaderboardRowDto> rows;
      if (widget.isAuthenticated) {
        rows = await client.gamification.getLeaderboard(
          scope: _scope,
          period: _period,
          search: _searchCtrl.text.trim().isEmpty
              ? null
              : _searchCtrl.text.trim(),
          limit: 100,
        );
      } else {
        rows = await client.publicShowcase.getPublicLeaderboardPreview(
          limit: 20,
        );
      }
      if (!mounted) return;
      setState(() {
        _rows = rows;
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

  Future<void> _addFriend() async {
    final handle = _friendCtrl.text.trim();
    if (handle.isEmpty) return;
    try {
      await client.gamification.addFriendByUsername(handle);
      _friendCtrl.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Added @$handle to your friends leaderboard!'),
          backgroundColor: GqColors.emerald,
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

  @override
  Widget build(BuildContext context) {
    final top3 = _rows.take(3).toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                eyebrow: 'Live Rankings',
                title: 'GreenQuest AI Leaderboard',
                subtitle: widget.isAuthenticated
                    ? 'Rankings update automatically after approved submissions via Serverpod real-time streams.'
                    : 'Previewing top public contributors. Sign in for College, Friends, Weekly, and Monthly boards.',
                trailing: IconButton(
                  onPressed: _load,
                  tooltip: 'Refresh rankings',
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ),
              const SizedBox(height: 20),
              if (widget.isAuthenticated)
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
                          SegmentedButton<LeaderboardScope>(
                            segments: const [
                              ButtonSegment(
                                value: LeaderboardScope.global,
                                label: Text('Global'),
                                icon: Icon(Icons.public_rounded, size: 16),
                              ),
                              ButtonSegment(
                                value: LeaderboardScope.college,
                                label: Text('College'),
                                icon: Icon(Icons.school_rounded, size: 16),
                              ),
                              ButtonSegment(
                                value: LeaderboardScope.friends,
                                label: Text('Friends'),
                                icon: Icon(Icons.group_rounded, size: 16),
                              ),
                            ],
                            selected: {_scope},
                            onSelectionChanged: (s) {
                              setState(() => _scope = s.first);
                              _load();
                            },
                          ),
                          SegmentedButton<LeaderboardPeriod>(
                            segments: const [
                              ButtonSegment(
                                value: LeaderboardPeriod.weekly,
                                label: Text('Weekly'),
                              ),
                              ButtonSegment(
                                value: LeaderboardPeriod.monthly,
                                label: Text('Monthly'),
                              ),
                              ButtonSegment(
                                value: LeaderboardPeriod.allTime,
                                label: Text('All-Time'),
                              ),
                            ],
                            selected: {_period},
                            onSelectionChanged: (s) {
                              setState(() => _period = s.first);
                              _load();
                            },
                          ),
                          SizedBox(
                            width: 240,
                            child: TextField(
                              controller: _searchCtrl,
                              onChanged: (_) => _load(silent: true),
                              decoration: const InputDecoration(
                                hintText: 'Search name, @user, college',
                                prefixIcon: Icon(Icons.search_rounded),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (_scope == LeaderboardScope.friends) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _friendCtrl,
                                onSubmitted: (_) => _addFriend(),
                                decoration: const InputDecoration(
                                  hintText: 'Add a friend by @username',
                                  prefixIcon: Icon(Icons.person_add_rounded),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: _addFriend,
                              child: const Text('Add Friend'),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: GqColors.mintWash,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: GqColors.mintBorder),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.lock_open_rounded,
                        color: GqColors.emerald,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Sign in to filter by College, Friends, Weekly, or Monthly rankings.',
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
                  title: 'Could not load rankings',
                  description: _error!,
                  action: ElevatedButton(
                    onPressed: _load,
                    child: const Text('Retry'),
                  ),
                )
              else if (_rows.isEmpty)
                EmptyStateView(
                  icon: Icons.leaderboard_rounded,
                  title: 'No leaderboard entries yet',
                  description:
                      'Complete verified challenges to appear here. Every approved action updates the rankings immediately.',
                )
              else ...[
                if (top3.length >= 2) ...[
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth >= 680;
                      final cards = [
                        for (final r in top3) _PodiumCard(row: r),
                      ];
                      if (wide) {
                        return Row(
                          children: [
                            for (var i = 0; i < cards.length; i++) ...[
                              Expanded(child: cards[i]),
                              if (i < cards.length - 1)
                                const SizedBox(width: 16),
                            ],
                          ],
                        );
                      }
                      return Column(
                        children: [
                          for (final c in cards) ...[
                            c,
                            const SizedBox(height: 12),
                          ],
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
                GqSurfaceCard(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      for (var i = 0; i < _rows.length; i++) ...[
                        _LeaderboardRowTile(row: _rows[i]),
                        if (i < _rows.length - 1)
                          const Divider(height: 1, indent: 16, endIndent: 16),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PodiumCard extends StatelessWidget {
  final LeaderboardRowDto row;
  const _PodiumCard({required this.row});

  @override
  Widget build(BuildContext context) {
    final accent = switch (row.rank) {
      1 => GqColors.amber,
      2 => const Color(0xFF64748B),
      _ => GqColors.orange,
    };
    return GqSurfaceCard(
      color: row.rank == 1 ? GqColors.amberBg : GqColors.surface,
      border: Border.all(
        color: row.rank == 1
            ? GqColors.amber.withValues(alpha: 0.45)
            : GqColors.border,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '#${row.rank}',
              style: GqTheme.mono(
                fontSize: 12,
                color: accent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 10),
          UserAvatar(displayName: row.displayName, size: 52),
          const SizedBox(height: 10),
          Text(
            row.displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GqTheme.display(fontSize: 16, color: GqColors.forestDeep),
          ),
          Text(
            row.college ?? '@${row.username}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: GqColors.inkSubtle),
          ),
          const SizedBox(height: 10),
          XpPill(xp: row.xp),
        ],
      ),
    );
  }
}

class _LeaderboardRowTile extends StatelessWidget {
  final LeaderboardRowDto row;
  const _LeaderboardRowTile({required this.row});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: row.isCurrentUser
          ? GqColors.mintWash.withValues(alpha: 0.7)
          : null,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
      child: Row(
        children: [
          SizedBox(
            width: 38,
            child: Text(
              '#${row.rank}',
              style: GqTheme.mono(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: row.rank <= 3 ? GqColors.amber : GqColors.inkMuted,
              ),
            ),
          ),
          UserAvatar(displayName: row.displayName, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.isCurrentUser
                      ? '${row.displayName} (You)'
                      : row.displayName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: GqColors.ink,
                  ),
                ),
                Text(
                  '@${row.username}${row.college != null && row.college!.isNotEmpty ? ' • ${row.college}' : ''}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: GqColors.inkSubtle,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Lvl ${row.level}',
            style: GqTheme.mono(fontSize: 12, color: GqColors.inkMuted),
          ),
          const SizedBox(width: 14),
          Text(
            '${row.completedCount} done',
            style: const TextStyle(fontSize: 12, color: GqColors.inkSubtle),
          ),
          const SizedBox(width: 14),
          XpPill(xp: row.xp),
        ],
      ),
    );
  }
}
