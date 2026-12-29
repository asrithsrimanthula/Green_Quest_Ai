import 'dart:math' as math;
import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/gq_theme.dart';

/// Visual variant presets for [GqGlassPanel] so every GreenQuest AI surface
/// shares consistent frosting, glass rim borders, reflections, and contrast.
enum GqGlassVariant {
  /// High-readability frosted white glass over the soft nature backdrop.
  light,

  /// Semi-transparent tinted emerald glass for banners and hero cards.
  emerald,

  /// Crisp soft-green frosted accent glass for highlights and reward callouts.
  accent,

  /// Frosted bright glass for login/registration forms over vibrant scenery.
  heroForm,
}

/// Reusable glassmorphism panel featuring:
/// - Real `BackdropFilter` frosted blur
/// - Layered translucent gradient surface + soft white glass rim border
/// - Ambient `#14532D` green shadows
/// - Optional subtle mouse-driven 3D tilt (`enableTilt3D`)
/// - Optional softly glowing emerald hover border
/// - Optional drifting diagonal gradient reflection sheen (`enableSheen`)
/// - Optional gentle floating bob (`enableFloat`)
///
/// Respects `MediaQuery.disableAnimationsOf(context)` for reduced motion.
class GqGlassPanel extends StatefulWidget {
  final Widget child;
  final GqGlassVariant variant;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double? blurSigma;
  final Color? tintColor;
  final Border? border;
  final VoidCallback? onTap;
  final bool enableTilt3D;
  final bool enableSheen;
  final bool enableFloat;
  final double floatOffset;
  final double floatAmplitude;

  const GqGlassPanel({
    super.key,
    required this.child,
    this.variant = GqGlassVariant.light,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = 22,
    this.blurSigma,
    this.tintColor,
    this.border,
    this.onTap,
    this.enableTilt3D = false,
    this.enableSheen = false,
    this.enableFloat = false,
    this.floatOffset = 0,
    this.floatAmplitude = 5.0,
  });

  @override
  State<GqGlassPanel> createState() => _GqGlassPanelState();
}

class _GqGlassPanelState extends State<GqGlassPanel>
    with TickerProviderStateMixin {
  bool _hovered = false;
  Offset _localHover = Offset.zero;
  Size _panelSize = Size.zero;

  AnimationController? _sheenCtrl;
  AnimationController? _floatCtrl;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _syncControllers();
  }

  void _syncControllers() {
    if (widget.enableSheen && _sheenCtrl == null) {
      _sheenCtrl = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 9),
      );
    }
    if (widget.enableFloat && _floatCtrl == null) {
      _floatCtrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 4400),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    _updatePlayback();
  }

  @override
  void didUpdateWidget(covariant GqGlassPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncControllers();
    _updatePlayback();
  }

  void _updatePlayback() {
    if (_sheenCtrl != null) {
      if (_reduceMotion || !widget.enableSheen) {
        _sheenCtrl!.stop();
        _sheenCtrl!.value = 0.25;
      } else if (!_sheenCtrl!.isAnimating) {
        _sheenCtrl!.repeat();
      }
    }
    if (_floatCtrl != null) {
      if (_reduceMotion || !widget.enableFloat) {
        _floatCtrl!.stop();
        _floatCtrl!.value = 0.0;
      } else if (!_floatCtrl!.isAnimating) {
        _floatCtrl!.repeat();
      }
    }
  }

  @override
  void dispose() {
    _sheenCtrl?.dispose();
    _floatCtrl?.dispose();
    super.dispose();
  }

  List<Color> _surfaceColors() {
    if (widget.tintColor != null) {
      return [
        widget.tintColor!.withValues(alpha: 0.80),
        widget.tintColor!.withValues(alpha: 0.62),
      ];
    }
    return switch (widget.variant) {
      GqGlassVariant.light => [
        Colors.white.withValues(alpha: _hovered ? 0.82 : 0.74),
        Colors.white.withValues(alpha: _hovered ? 0.64 : 0.56),
      ],
      GqGlassVariant.emerald => [
        GqColors.forestDeep.withValues(alpha: 0.74),
        GqColors.forestMid.withValues(alpha: 0.62),
      ],
      GqGlassVariant.accent => [
        GqColors.mintWash.withValues(alpha: 0.78),
        Colors.white.withValues(alpha: 0.58),
      ],
      GqGlassVariant.heroForm => [
        Colors.white.withValues(alpha: 0.84),
        Colors.white.withValues(alpha: 0.68),
      ],
    };
  }

  Border _resolvedBorder() {
    if (widget.border != null) return widget.border!;
    if (_hovered && (widget.onTap != null || widget.enableTilt3D)) {
      return Border.all(
        color: widget.variant == GqGlassVariant.emerald
            ? GqColors.sproutLime.withValues(alpha: 0.65)
            : GqColors.emeraldBright.withValues(alpha: 0.62),
        width: 1.4,
      );
    }
    return switch (widget.variant) {
      GqGlassVariant.emerald => Border.all(
        color: Colors.white.withValues(alpha: 0.28),
        width: 1.2,
      ),
      GqGlassVariant.accent => Border.all(
        color: Colors.white.withValues(alpha: 0.78),
        width: 1.3,
      ),
      _ => Border.all(
        color: Colors.white.withValues(alpha: 0.86),
        width: 1.3,
      ),
    };
  }

  Matrix4 _tiltMatrix(bool enableTilt) {
    if (!enableTilt || !_hovered || _reduceMotion || _panelSize.isEmpty) {
      return Matrix4.identity();
    }
    final nx = ((_localHover.dx / _panelSize.width) - 0.5).clamp(-0.5, 0.5);
    final ny = ((_localHover.dy / _panelSize.height) - 0.5).clamp(-0.5, 0.5);
    return Matrix4.identity()
      ..setEntry(3, 2, 0.0012)
      ..rotateX(-ny * 0.055)
      ..rotateY(nx * 0.055)
      ..translateByDouble(0.0, -3.5, 0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    final allowDesktopEffects = screenW >= 700;
    final sigma = widget.blurSigma ?? (allowDesktopEffects ? 18.0 : 12.0);
    final radius = BorderRadius.circular(widget.borderRadius);
    final useTilt = widget.enableTilt3D && allowDesktopEffects;
    final shadowAlpha = _hovered
        ? (widget.variant == GqGlassVariant.emerald ? 0.28 : 0.16)
        : (widget.variant == GqGlassVariant.emerald ? 0.20 : 0.09);

    Widget content = Padding(padding: widget.padding, child: widget.child);

    if (widget.enableSheen && _sheenCtrl != null) {
      content = Stack(
        fit: StackFit.passthrough,
        alignment: Alignment.center,
        children: [
          content,
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _sheenCtrl!,
                builder: (_, _) {
                  final pos = -1.8 + _sheenCtrl!.value * 3.6;
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      gradient: LinearGradient(
                        begin: Alignment(pos - 0.5, -1.0),
                        end: Alignment(pos + 0.5, 1.0),
                        colors: [
                          Colors.transparent,
                          Colors.white.withValues(
                            alpha: widget.variant == GqGlassVariant.emerald
                                ? 0.08
                                : 0.18,
                          ),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      );
    }

    Widget surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: GqColors.forestMid.withValues(alpha: shadowAlpha),
            blurRadius: _hovered ? 32 : 24,
            offset: Offset(0, _hovered ? 12 : 8),
          ),
          if (_hovered && (widget.onTap != null || widget.enableTilt3D))
            BoxShadow(
              color: GqColors.emeraldBright.withValues(alpha: 0.14),
              blurRadius: 20,
              spreadRadius: 0.5,
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
          child: AnimatedContainer(
            duration: _reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                colors: _surfaceColors(),
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: _resolvedBorder(),
            ),
            child: content,
          ),
        ),
      ),
    );

    if (widget.onTap != null) {
      surface = Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          splashColor: GqColors.emeraldBright.withValues(alpha: 0.16),
          onTap: widget.onTap,
          child: surface,
        ),
      );
    }

    if (useTilt || widget.onTap != null) {
      surface = MouseRegion(
        cursor: widget.onTap != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onHover: useTilt
            ? (event) {
                final box = context.findRenderObject() as RenderBox?;
                if (box != null && box.hasSize) {
                  _panelSize = box.size;
                }
                setState(() => _localHover = event.localPosition);
              }
            : null,
        onExit: (_) => setState(() {
          _hovered = false;
          _localHover = Offset.zero;
        }),
        child: AnimatedContainer(
          duration: _reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          transformAlignment: Alignment.center,
          transform: useTilt
              ? _tiltMatrix(true)
              : Matrix4.translationValues(
                  0,
                  !_reduceMotion && _hovered && widget.onTap != null ? -3.0 : 0,
                  0,
                ),
          child: surface,
        ),
      );
    }

    if (widget.enableFloat && _floatCtrl != null) {
      return AnimatedBuilder(
        animation: _floatCtrl!,
        builder: (_, child) {
          final dy = _reduceMotion
              ? 0.0
              : math.sin(
                      (_floatCtrl!.value + widget.floatOffset) * math.pi * 2,
                    ) *
                    widget.floatAmplitude;
          return Transform.translate(offset: Offset(0, dy), child: child);
        },
        child: surface,
      );
    }

    return surface;
  }
}

/// Nature-inspired blurred background canvas shared across all internal pages
/// so every frosted glass panel refracts real green scenery, sunlit orbs, and
/// delicate floating leaves while preserving crisp text contrast.
class GqNatureGlassBackdrop extends StatefulWidget {
  final Widget child;

  /// Controls how vividly the blurred landscape artwork shows through.
  /// Use `~0.20` for internal dashboards/tables and `~0.76` for Auth.
  final double artworkOpacity;
  final double artworkBlur;
  final bool showLeaves;

  const GqNatureGlassBackdrop({
    super.key,
    required this.child,
    this.artworkOpacity = 0.20,
    this.artworkBlur = 22.0,
    this.showLeaves = true,
  });

  @override
  State<GqNatureGlassBackdrop> createState() => _GqNatureGlassBackdropState();
}

class _GqNatureGlassBackdropState extends State<GqNatureGlassBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ambient;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 34),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disable = MediaQuery.disableAnimationsOf(context);
    if (disable != _reduceMotion) {
      _reduceMotion = disable;
      if (_reduceMotion) {
        _ambient.stop();
        _ambient.value = 0.2;
      } else {
        _ambient.repeat();
      }
    } else if (!_reduceMotion && !_ambient.isAnimating) {
      _ambient.repeat();
    }
  }

  @override
  void dispose() {
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. Soft nature-green gradient foundation
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFE7F5EC),
                  GqColors.paper,
                  Color(0xFFE2F4E8),
                  Color(0xFFF3FAF1),
                ],
                stops: [0.0, 0.34, 0.72, 1.0],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),

        // 2. Softly blurred alpine nature landscape connecting internal pages
        //    visually to the landing page.
        Positioned.fill(
          child: IgnorePointer(
            child: Opacity(
              opacity: widget.artworkOpacity,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                  sigmaX: widget.artworkBlur,
                  sigmaY: widget.artworkBlur,
                  tileMode: TileMode.clamp,
                ),
                child: Image.asset(
                  'assets/hero_landscape.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        ),

        // 3. Ambient sunlit emerald/lime light pools + delicate floating leaves
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _ambient,
                builder: (_, _) => CustomPaint(
                  painter: _NatureAmbientPainter(
                    progress: _ambient.value,
                    showLeaves: widget.showLeaves,
                    vivid: widget.artworkOpacity > 0.45,
                  ),
                ),
              ),
            ),
          ),
        ),

        // 4. Actual page content
        Positioned.fill(child: widget.child),
      ],
    );
  }
}

class _NatureAmbientPainter extends CustomPainter {
  final double progress;
  final bool showLeaves;
  final bool vivid;

  _NatureAmbientPainter({
    required this.progress,
    required this.showLeaves,
    required this.vivid,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final phase = progress * math.pi * 2;
    final orbStrength = vivid ? 0.22 : 0.16;

    // Gentle drifting ambient light pools
    final p1 = Offset(
      w * 0.12 + math.sin(phase) * 32,
      h * 0.16 + math.cos(phase) * 24,
    );
    canvas.drawCircle(
      p1,
      math.max(180, w * 0.30),
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                GqColors.sproutLime.withValues(alpha: orbStrength),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(center: p1, radius: math.max(180, w * 0.30)),
            ),
    );

    final p2 = Offset(
      w * 0.88 + math.cos(phase) * 30,
      h * 0.28 + math.sin(phase) * 28,
    );
    canvas.drawCircle(
      p2,
      math.max(200, w * 0.32),
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                GqColors.emeraldBright.withValues(alpha: orbStrength * 0.85),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(center: p2, radius: math.max(200, w * 0.32)),
            ),
    );

    final p3 = Offset(
      w * 0.45 + math.sin(phase * 2) * 28,
      h * 0.88 + math.cos(phase) * 20,
    );
    canvas.drawCircle(
      p3,
      math.max(190, w * 0.28),
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                GqColors.forestMid.withValues(alpha: vivid ? 0.14 : 0.08),
                Colors.transparent,
              ],
            ).createShader(
              Rect.fromCircle(center: p3, radius: math.max(190, w * 0.28)),
            ),
    );

    if (!showLeaves) return;

    final leaves = [
      (0.14, 0.90, 1.0, 0.04, GqColors.emeraldBright),
      (0.32, 0.78, 2.0, 0.27, GqColors.sproutLime),
      (0.56, 0.86, 1.0, 0.51, GqColors.emeraldBright),
      (0.76, 0.74, 2.0, 0.73, GqColors.forestMid),
      (0.24, 0.84, 1.0, 0.88, GqColors.sproutLime),
      (0.84, 0.72, 1.0, 0.42, GqColors.emeraldBright),
    ];
    final leafAlpha = vivid ? 0.62 : 0.22;
    for (final (baseY, sc, speed, off, color) in leaves) {
      final cycle = (progress * speed + off) % 1.0;
      final x = w * (-0.06 + cycle * 1.12);
      final y = h * (baseY + math.sin(phase * 2 + off * 14) * 0.05);
      final rot =
          math.sin(phase * 3 + off * 12) * 0.65 +
          math.sin(cycle * math.pi * 2) * 0.6;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(rot);
      canvas.scale(sc);
      final leaf = Path()
        ..moveTo(0, -10)
        ..quadraticBezierTo(9, -2, 0, 10)
        ..quadraticBezierTo(-9, -2, 0, -10)
        ..close();
      canvas.drawPath(
        leaf,
        Paint()..color = color.withValues(alpha: leafAlpha),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _NatureAmbientPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Interactive frosted glass pill CTA button with smooth scale and green glow.
class GqGlassButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final String label;
  final bool primary;

  const GqGlassButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    this.primary = true,
  });

  @override
  State<GqGlassButton> createState() => _GqGlassButtonState();
}

class _GqGlassButtonState extends State<GqGlassButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    final enabled = widget.onPressed != null;
    final activeHover = enabled && _hovered && !disableMotion;

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: activeHover ? 1.035 : 1.0,
        duration: disableMotion
            ? Duration.zero
            : const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          child: InkWell(
            onTap: widget.onPressed,
            borderRadius: BorderRadius.circular(999),
            child: AnimatedContainer(
              duration: disableMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                gradient: widget.primary
                    ? LinearGradient(
                        colors: activeHover
                            ? const [
                                Color(0xFF16A34A),
                                GqColors.emeraldBright,
                              ]
                            : const [
                                GqColors.forestMid,
                                GqColors.emeraldBright,
                              ],
                      )
                    : null,
                color: widget.primary
                    ? null
                    : Colors.white.withValues(alpha: activeHover ? 0.88 : 0.66),
                border: Border.all(
                  color: widget.primary
                      ? GqColors.sproutLime.withValues(
                          alpha: activeHover ? 0.9 : 0.5,
                        )
                      : Colors.white.withValues(alpha: 0.9),
                  width: 1.3,
                ),
                boxShadow: [
                  if (widget.primary && enabled)
                    BoxShadow(
                      color: GqColors.emeraldBright.withValues(
                        alpha: activeHover ? 0.45 : 0.25,
                      ),
                      blurRadius: activeHover ? 22 : 14,
                      offset: const Offset(0, 5),
                    ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    widget.icon,
                    size: 18,
                    color: widget.primary ? Colors.white : GqColors.forestDeep,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.label,
                    style: TextStyle(
                      color: widget.primary
                          ? Colors.white
                          : GqColors.forestDeep,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
