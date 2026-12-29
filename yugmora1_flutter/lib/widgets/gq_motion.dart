import 'dart:math' as math;
import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/gq_theme.dart';
import 'gq_glass.dart';

/// Soft nature-inspired blurred glass backdrop shared across internal screens
/// so they visually connect to the animated alpine landing page.
class GqSoftBackdrop extends StatelessWidget {
  final Widget child;
  const GqSoftBackdrop({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return GqNatureGlassBackdrop(
      artworkOpacity: 0.22,
      artworkBlur: 22.0,
      showLeaves: true,
      child: child,
    );
  }
}

/// Smooth fade-in and subtle slide-up entrance for pages and sections.
/// Respects `MediaQuery.disableAnimationsOf(context)`.
class GqPageEntrance extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  const GqPageEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 460),
    this.offsetY = 18,
  });

  @override
  State<GqPageEntrance> createState() => _GqPageEntranceState();
}

class _GqPageEntranceState extends State<GqPageEntrance> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _visible = true);
      });
    } else {
      Future<void>.delayed(widget.delay, () {
        if (mounted) setState(() => _visible = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return AnimatedOpacity(
      opacity: _visible ? 1.0 : 0.0,
      duration: widget.duration,
      curve: Curves.easeOutCubic,
      child: AnimatedContainer(
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          0,
          _visible ? 0 : widget.offsetY,
          0,
        ),
        child: widget.child,
      ),
    );
  }
}

/// Staggered list/grid item entrance based on [index].
class GqStaggeredItem extends StatelessWidget {
  final int index;
  final Widget child;
  final int stepMs;
  final double offsetY;

  const GqStaggeredItem({
    super.key,
    required this.index,
    required this.child,
    this.stepMs = 55,
    this.offsetY = 16,
  });

  @override
  Widget build(BuildContext context) {
    final capped = math.min(index, 8);
    return GqPageEntrance(
      delay: Duration(milliseconds: capped * stepMs),
      duration: const Duration(milliseconds: 480),
      offsetY: offsetY,
      child: child,
    );
  }
}

/// Smoothly animated XP, level, or category progress bar with gradient fill.
class GqAnimatedProgressBar extends StatelessWidget {
  final double value;
  final double height;
  final Color? trackColor;
  final List<Color>? gradientColors;
  final Duration duration;

  const GqAnimatedProgressBar({
    super.key,
    required this.value,
    this.height = 10,
    this.trackColor,
    this.gradientColors,
    this.duration = const Duration(milliseconds: 850),
  });

  @override
  Widget build(BuildContext context) {
    final clamped = value.clamp(0.0, 1.0);
    final colors =
        gradientColors ??
        const [
          GqColors.forestMid,
          GqColors.emeraldBright,
          GqColors.sproutLime,
        ];
    final bg = trackColor ?? GqColors.surfaceAlt;

    Widget buildBar(double v) => Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      clipBehavior: Clip.antiAlias,
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: v.clamp(0.0, 1.0),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: LinearGradient(colors: colors),
          ),
        ),
      ),
    );

    if (MediaQuery.disableAnimationsOf(context)) return buildBar(clamped);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (_, v, _) => buildBar(v),
    );
  }
}

/// Parses numeric strings like `"250"`, `"#1"`, `"85%"`, `"3d"`, `"12+"` and
/// counts them up smoothly on load or change.
class GqAnimatedValueText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Duration duration;

  const GqAnimatedValueText(
    this.text, {
    super.key,
    required this.style,
    this.duration = const Duration(milliseconds: 900),
  });

  @override
  Widget build(BuildContext context) {
    final match = RegExp(r'^([^0-9\-]*)(\d+)(.*)$').firstMatch(text.trim());
    if (match == null || MediaQuery.disableAnimationsOf(context)) {
      return Text(text, style: style);
    }
    final prefix = match.group(1) ?? '';
    final target = int.tryParse(match.group(2) ?? '');
    final suffix = match.group(3) ?? '';
    if (target == null || target <= 0) {
      return Text(text, style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: target.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (_, val, _) =>
          Text('$prefix${val.round()}$suffix', style: style),
    );
  }
}

/// Animated botanical dark-green gradient banner with softly drifting ambient
/// orbs and delicate floating leaf accents.
class GqAnimatedGradientHeader extends StatefulWidget {
  final Widget child;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry padding;
  final bool showLeaves;

  const GqAnimatedGradientHeader({
    super.key,
    required this.child,
    this.borderRadius,
    this.padding = const EdgeInsets.all(24),
    this.showLeaves = true,
  });

  @override
  State<GqAnimatedGradientHeader> createState() =>
      _GqAnimatedGradientHeaderState();
}

class _GqAnimatedGradientHeaderState extends State<GqAnimatedGradientHeader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 18),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disable = MediaQuery.disableAnimationsOf(context);
    if (disable != _reduceMotion) {
      _reduceMotion = disable;
      if (_reduceMotion) {
        _ctrl.stop();
        _ctrl.value = 0.25;
      } else {
        _ctrl.repeat();
      }
    } else if (!_reduceMotion && !_ctrl.isAnimating) {
      _ctrl.repeat();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.borderRadius ?? BorderRadius.circular(24);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: GqColors.forestMid.withValues(alpha: 0.22),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _ctrl,
                  builder: (_, _) {
                    final phase = _ctrl.value * math.pi * 2;
                    final shift = math.sin(phase) * 0.24;
                    return DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: radius,
                        gradient: LinearGradient(
                          colors: [
                            GqColors.forestDeep.withValues(alpha: 0.84),
                            GqColors.forestMid.withValues(alpha: 0.76),
                            const Color(0xFF176B3E).withValues(alpha: 0.72),
                          ],
                          begin: Alignment(-1.0 + shift, -1.0),
                          end: Alignment(1.0 - shift, 1.0),
                        ),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.28),
                          width: 1.3,
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Subtle moving diagonal glass reflection + orbs + floating leaves
              Positioned.fill(
                child: IgnorePointer(
                  child: RepaintBoundary(
                    child: AnimatedBuilder(
                      animation: _ctrl,
                      builder: (_, _) => CustomPaint(
                        painter: _HeaderOrbPainter(
                          progress: _ctrl.value,
                          showLeaves: widget.showLeaves,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(padding: widget.padding, child: widget.child),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderOrbPainter extends CustomPainter {
  final double progress;
  final bool showLeaves;

  _HeaderOrbPainter({required this.progress, required this.showLeaves});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final phase = progress * math.pi * 2;

    final orb1 = Offset(
      w * 0.88 + math.sin(phase) * 18,
      h * 0.16 + math.cos(phase) * 12,
    );
    canvas.drawCircle(
      orb1,
      math.max(90, w * 0.24),
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                GqColors.sproutLime.withValues(alpha: 0.20),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(center: orb1, radius: math.max(90, w * 0.24)),
            ),
    );

    final orb2 = Offset(
      w * 0.14 + math.cos(phase) * 16,
      h * 0.92 + math.sin(phase) * 10,
    );
    canvas.drawCircle(
      orb2,
      math.max(80, w * 0.20),
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                GqColors.emeraldBright.withValues(alpha: 0.18),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(center: orb2, radius: math.max(80, w * 0.20)),
            ),
    );

    if (!showLeaves) return;
    final leaves = [
      (0.18, 0.22, 0.85, 0.0, GqColors.sproutLime),
      (0.72, 0.26, 0.72, 0.33, GqColors.emeraldBright),
      (0.50, 0.78, 0.65, 0.67, GqColors.sproutLime),
      (0.86, 0.70, 0.80, 0.50, GqColors.emeraldBright),
    ];
    for (final (lx, ly, sc, off, col) in leaves) {
      final p = (progress + off) % 1.0;
      final pos = Offset(
        w * lx + math.sin(phase + off * 12) * 14,
        h * ly + math.cos(phase * 2 + off * 10) * 10,
      );
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(math.sin(p * math.pi * 2) * 0.5 + 0.4);
      canvas.scale(sc);
      final leaf = Path()
        ..moveTo(0, -10)
        ..quadraticBezierTo(9, -2, 0, 10)
        ..quadraticBezierTo(-9, -2, 0, -10)
        ..close();
      canvas.drawPath(leaf, Paint()..color = col.withValues(alpha: 0.22));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _HeaderOrbPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Subtle floating ambient icon bob (used on empty states, trophies, emblems).
class GqAmbientIcon extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration duration;

  const GqAmbientIcon({
    super.key,
    required this.child,
    this.amplitude = 4.5,
    this.duration = const Duration(milliseconds: 3000),
  });

  @override
  State<GqAmbientIcon> createState() => _GqAmbientIconState();
}

class _GqAmbientIconState extends State<GqAmbientIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disable = MediaQuery.disableAnimationsOf(context);
    if (disable != _reduceMotion) {
      _reduceMotion = disable;
      if (_reduceMotion) {
        _ctrl.stop();
        _ctrl.value = 0;
      } else {
        _ctrl.repeat();
      }
    } else if (!_reduceMotion && !_ctrl.isAnimating) {
      _ctrl.repeat();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, child) {
        final dy = _reduceMotion
            ? 0.0
            : math.sin(_ctrl.value * math.pi * 2) * widget.amplitude;
        return Transform.translate(offset: Offset(0, dy), child: child);
      },
      child: widget.child,
    );
  }
}

/// Subtle pulsing glow wrapper for unlocked badges and #1 podium cards.
class GqGlowHighlight extends StatefulWidget {
  final Widget child;
  final Color glowColor;
  final double borderRadius;
  final bool enabled;

  const GqGlowHighlight({
    super.key,
    required this.child,
    this.glowColor = GqColors.emeraldBright,
    this.borderRadius = 18,
    this.enabled = true,
  });

  @override
  State<GqGlowHighlight> createState() => _GqGlowHighlightState();
}

class _GqGlowHighlightState extends State<GqGlowHighlight>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disable = MediaQuery.disableAnimationsOf(context);
    _reduceMotion = disable;
    if (!widget.enabled || _reduceMotion) {
      _ctrl.stop();
      _ctrl.value = 0.5;
    } else if (!_ctrl.isAnimating) {
      _ctrl.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant GqGlowHighlight oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.enabled || _reduceMotion) {
      _ctrl.stop();
      _ctrl.value = 0.5;
    } else if (!_ctrl.isAnimating) {
      _ctrl.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, child) {
        final alpha = 0.14 + _ctrl.value * 0.16;
        final blur = 14.0 + _ctrl.value * 12.0;
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            boxShadow: [
              BoxShadow(
                color: widget.glowColor.withValues(alpha: alpha),
                blurRadius: blur,
                spreadRadius: 0.5,
              ),
            ],
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Lightweight shimmer loading skeleton matching GreenQuest's botanical theme.
class GqPageSkeleton extends StatefulWidget {
  final int cardCount;
  const GqPageSkeleton({super.key, this.cardCount = 4});

  @override
  State<GqPageSkeleton> createState() => _GqPageSkeletonState();
}

class _GqPageSkeletonState extends State<GqPageSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disable = MediaQuery.disableAnimationsOf(context);
    if (disable != _reduceMotion) {
      _reduceMotion = disable;
      if (_reduceMotion) {
        _ctrl.stop();
        _ctrl.value = 0.5;
      } else {
        _ctrl.repeat(reverse: true);
      }
    } else if (!_reduceMotion && !_ctrl.isAnimating) {
      _ctrl.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, _) {
        final base = Color.lerp(
          const Color(0xFFE6F0E7),
          const Color(0xFFD6ECD9),
          _ctrl.value,
        )!;
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(base, width: 160, height: 22, radius: 999),
                  const SizedBox(height: 12),
                  _box(base, width: 320, height: 34, radius: 10),
                  const SizedBox(height: 24),
                  _box(base, width: double.infinity, height: 112, radius: 22),
                  const SizedBox(height: 20),
                  for (var i = 0; i < widget.cardCount; i++) ...[
                    _box(base, width: double.infinity, height: 84, radius: 18),
                    const SizedBox(height: 14),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _box(
    Color color, {
    required double width,
    required double height,
    required double radius,
  }) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

/// Smooth scale + fade modal dialog helper matching GreenQuest's easing curve.
Future<T?> showGqDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  final disableMotion = MediaQuery.disableAnimationsOf(context);
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss dialog',
    barrierColor: GqColors.forestDeep.withValues(alpha: 0.48),
    transitionDuration: disableMotion
        ? Duration.zero
        : const Duration(milliseconds: 260),
    pageBuilder: (ctx, _, _) => builder(ctx),
    transitionBuilder: (ctx, anim, _, child) {
      if (disableMotion) return child;
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.95, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}
