import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../theme/gq_theme.dart';
import 'gq_widgets.dart';

/// Custom scroll behavior enabling smooth touch, mouse, and trackpad drag.
class _HorizontalDragBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}

/// Continuously scrolling horizontal achievement showcase:
/// "Green Actions. Real Achievements."
class AchievementCarouselSection extends StatefulWidget {
  final List<PublicAchievementDto> items;
  final bool loading;
  final VoidCallback onExploreChallenges;

  const AchievementCarouselSection({
    super.key,
    required this.items,
    required this.loading,
    required this.onExploreChallenges,
  });

  @override
  State<AchievementCarouselSection> createState() =>
      _AchievementCarouselSectionState();
}

class _AchievementCarouselSectionState extends State<AchievementCarouselSection>
    with SingleTickerProviderStateMixin {
  final ScrollController _controller = ScrollController();
  late final Ticker _ticker;
  Duration? _lastElapsed;
  bool _isHovering = false;
  bool _isDragging = false;
  static const double _pixelsPerSecond = 34.0;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick)..start();
  }

  void _onTick(Duration elapsed) {
    final prev = _lastElapsed;
    _lastElapsed = elapsed;
    if (prev == null || _isHovering || _isDragging || !_controller.hasClients) {
      return;
    }
    if (widget.items.length < 2) return;
    final dt = (elapsed - prev).inMicroseconds / 1e6;
    if (dt <= 0 || dt > 0.25) return;

    final maxExtent = _controller.position.maxScrollExtent;
    if (maxExtent <= 0) return;

    final halfExtent = maxExtent / 2.0;
    var next = _controller.offset + (_pixelsPerSecond * dt);
    if (next >= halfExtent) {
      next -= halfExtent;
    }
    _controller.jumpTo(next);
  }

  void _scrollBy(double delta) {
    if (!_controller.hasClients) return;
    final target = (_controller.offset + delta).clamp(
      0.0,
      _controller.position.maxScrollExtent,
    );
    _controller.animateTo(
      target,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _ticker.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = screenWidth < 600
        ? 270.0
        : screenWidth < 1024
        ? 300.0
        : 320.0;
    final showingSamples =
        widget.items.isNotEmpty && widget.items.every((e) => e.isSampleExample);

    // Duplicate items once for seamless continuous marquee loop.
    final loopItems = widget.items.length >= 2
        ? [...widget.items, ...widget.items]
        : widget.items;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 56),
      decoration: const BoxDecoration(
        color: GqColors.surface,
        border: Border.symmetric(
          horizontal: BorderSide(color: GqColors.border),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      eyebrow: 'Community Showcase',
                      title: 'Green Actions. Real Achievements.',
                      subtitle: showingSamples
                          ? 'No public user achievements have been approved yet. Below are clearly labelled sample challenge examples waiting for the first verified contributors.'
                          : 'Verified, publicly consented environmental actions completed by GreenQuest AI members — fetched live from PostgreSQL via Serverpod.',
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _ArrowButton(
                            icon: Icons.chevron_left_rounded,
                            tooltip: 'Scroll left',
                            onTap: () => _scrollBy(-(cardWidth + 18)),
                          ),
                          const SizedBox(width: 8),
                          _ArrowButton(
                            icon: Icons.chevron_right_rounded,
                            tooltip: 'Scroll right',
                            onTap: () => _scrollBy(cardWidth + 18),
                          ),
                        ],
                      ),
                    ),
                    if (showingSamples) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: GqColors.amberBg,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: GqColors.amber.withValues(alpha: 0.35),
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              size: 16,
                              color: GqColors.amber,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Showing Sample Challenge Examples — Real approved achievements appear here automatically',
                              style: TextStyle(
                                color: GqColors.amber,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),
          if (widget.loading)
            const SizedBox(
              height: 310,
              child: Center(child: CircularProgressIndicator()),
            )
          else if (widget.items.isEmpty)
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: EmptyStateView(
                    icon: Icons.eco_rounded,
                    title: 'Be the first verified eco-champion',
                    description:
                        'Complete an environmental challenge, consent to showcase it publicly, and your achievement will scroll right here.',
                    action: ElevatedButton.icon(
                      onPressed: widget.onExploreChallenges,
                      icon: const Icon(Icons.explore_rounded, size: 18),
                      label: const Text('Explore Challenges'),
                    ),
                  ),
                ),
              ),
            )
          else
            MouseRegion(
              onEnter: (_) => setState(() => _isHovering = true),
              onExit: (_) => setState(() => _isHovering = false),
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification is ScrollStartNotification &&
                      notification.dragDetails != null) {
                    _isDragging = true;
                  } else if (notification is ScrollEndNotification) {
                    _isDragging = false;
                  }
                  return false;
                },
                child: ScrollConfiguration(
                  behavior: _HorizontalDragBehavior(),
                  child: SizedBox(
                    height: 332,
                    child: ListView.separated(
                      controller: _controller,
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemCount: loopItems.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 18),
                      itemBuilder: (context, index) => _AchievementCard(
                        item: loopItems[index],
                        width: cardWidth,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              _isHovering
                  ? 'Paused while hovering • Swipe or use arrows to browse'
                  : 'Auto-scrolling • Hover to pause • Swipe horizontally on mobile',
              style: const TextStyle(
                fontSize: 12,
                color: GqColors.inkSubtle,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _ArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: GqColors.paper,
        shape: const CircleBorder(side: BorderSide(color: GqColors.border)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, color: GqColors.forestDeep, size: 22),
          ),
        ),
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final PublicAchievementDto item;
  final double width;

  const _AchievementCard({
    required this.item,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final photoUrl = resolveMediaUrl(item.imageUrl);
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: GqColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: item.isSampleExample
              ? GqColors.amber.withValues(alpha: 0.35)
              : GqColors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: GqColors.forestDeep.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              if (photoUrl.isNotEmpty && !item.isSampleExample)
                Image.network(
                  photoUrl,
                  height: 158,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => EcoCategoryVisual(
                    categoryName: item.categoryName,
                    iconName: item.badgeIconName,
                    height: 158,
                  ),
                )
              else
                EcoCategoryVisual(
                  categoryName: item.categoryName,
                  iconName: item.badgeIconName,
                  height: 158,
                ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: item.isSampleExample
                        ? GqColors.amber
                        : GqColors.forestDeep.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.isSampleExample
                            ? Icons.auto_awesome_rounded
                            : Icons.verified_rounded,
                        size: 13,
                        color: item.isSampleExample
                            ? Colors.white
                            : GqColors.sproutLime,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.isSampleExample
                            ? 'Sample Example'
                            : 'Verified Action',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: XpPill(xp: item.xpEarned),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      DifficultyChip(difficulty: item.difficulty),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.categoryName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: GqColors.inkSubtle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GqTheme.display(
                      fontSize: 16.5,
                      color: GqColors.forestDeep,
                      height: 1.24,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      UserAvatar(
                        displayName: item.userDisplayName,
                        avatarUrl: item.avatarUrl,
                        size: 28,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.userDisplayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: GqColors.ink,
                              ),
                            ),
                            Text(
                              item.isSampleExample
                                  ? 'Example challenge'
                                  : friendlyDate(item.achievedAt),
                              style: const TextStyle(
                                fontSize: 11,
                                color: GqColors.inkSubtle,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: GqColors.mintWash,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          GqColors.iconFromName(item.badgeIconName),
                          color: GqColors.emerald,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
