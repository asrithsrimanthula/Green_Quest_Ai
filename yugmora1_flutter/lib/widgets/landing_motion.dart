import 'dart:math' as math;
import 'dart:ui';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// GreenQuest AI Flora-inspired landing page palette tokens.
class LandingPalette {
  LandingPalette._();

  static const Color forestGreen = Color(0xFF14532D);
  static const Color freshGreen = Color(0xFF22C55E);
  static const Color lime = Color(0xFFA3E635);
  static const Color offWhite = Color(0xFFF8FAF7);
  static const Color darkGreen = Color(0xFF163326);

  static const Color skyTop = Color(0xFF7EC8F2);
  static const Color skyMid = Color(0xFFC5EBFC);
  static const Color skyHorizon = Color(0xFFFFF8E7);
}

/// Full-bleed animated alpine nature landscape for the GreenQuest AI hero:
/// - Illustrated landscape artwork (`assets/hero_landscape.jpg`) with subtle
///   breathing zoom & scroll parallax (plus a painted fallback behind it)
/// - Softly pulsing morning sun glow & angled sunlit rays
/// - Drifting cream-colored layered clouds & valley mist
/// - Soaring distant birds gliding across the upper-right sky
/// - Subtle lake shimmer ripples
/// - Gently swaying foreground grass & pine silhouettes
/// - Floating tumbling leaves & sunlit ambient particles
/// - Seamless organic wave transition into `#F8FAF7`
///
/// Honors `MediaQuery.disableAnimationsOf(context)` for reduced motion.
class HeroLandscapeBackdrop extends StatefulWidget {
  final double scrollOffset;
  final Widget child;
  final bool hasWaveBottom;

  const HeroLandscapeBackdrop({
    super.key,
    required this.scrollOffset,
    required this.child,
    this.hasWaveBottom = true,
  });

  @override
  State<HeroLandscapeBackdrop> createState() => _HeroLandscapeBackdropState();
}

class _HeroLandscapeBackdropState extends State<HeroLandscapeBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ambient;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 40),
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
        _ambient.value = 0.25;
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
    final parallax = _reduceMotion
        ? 0.0
        : (widget.scrollOffset.clamp(0.0, 900.0) * 0.24);
    final midParallax = _reduceMotion
        ? 0.0
        : (widget.scrollOffset.clamp(0.0, 900.0) * 0.14);

    return ClipRect(
      child: Stack(
        children: [
          // 1. Base painted pastel sky & fallback alpine silhouette + artwork
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _ambient,
              builder: (context, _) {
                final t = _ambient.value;
                final breathe = _reduceMotion
                    ? 1.04
                    : 1.05 + math.sin(t * math.pi * 2) * 0.022;
                return Transform.translate(
                  offset: Offset(0, -parallax * 0.65),
                  child: Transform.scale(
                    scale: breathe,
                    alignment: Alignment.topCenter,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Immediate pastel alpine gradient & painted hills fallback
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                LandingPalette.skyTop,
                                LandingPalette.skyMid,
                                LandingPalette.skyHorizon,
                                Color(0xFFB7E4C7),
                                LandingPalette.forestGreen,
                              ],
                              stops: [0.0, 0.34, 0.56, 0.78, 1.0],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                        Image.asset(
                          'assets/hero_landscape.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, -0.05),
                          errorBuilder: (_, _, _) => const CustomPaint(
                            painter: _FallbackMountainPainter(),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 2. Subtle atmospheric sky mist & center readability glow
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.0, -0.22),
                  radius: 0.72,
                  colors: [
                    Colors.white.withValues(alpha: 0.42),
                    Colors.white.withValues(alpha: 0.14),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.48, 1.0],
                ),
              ),
            ),
          ),

          // 3. Soft sunlit rays, glowing sun halo, drifting clouds, valley mist & birds
          Positioned.fill(
            child: IgnorePointer(
              child: Transform.translate(
                offset: Offset(0, -midParallax * 0.5),
                child: RepaintBoundary(
                  child: AnimatedBuilder(
                    animation: _ambient,
                    builder: (context, _) => CustomPaint(
                      painter: _AtmosphereLayerPainter(
                        progress: _ambient.value,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 4. Lake shimmer, swaying foreground foliage, tumbling leaves & bokeh particles
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _ambient,
                  builder: (context, _) => CustomPaint(
                    painter: _ForegroundNaturePainter(progress: _ambient.value),
                  ),
                ),
              ),
            ),
          ),

          // 5. Hero UI content
          widget.child,

          // 6. Seamless organic curved meadow-white transition into next section
          if (widget.hasWaveBottom)
            const Positioned(
              left: 0,
              right: 0,
              bottom: -1,
              height: 78,
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _OrganicWavePainter(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FallbackMountainPainter extends CustomPainter {
  const _FallbackMountainPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final far = Path()
      ..moveTo(0, size.height * 0.62)
      ..lineTo(size.width * 0.16, size.height * 0.36)
      ..lineTo(size.width * 0.32, size.height * 0.52)
      ..lineTo(size.width * 0.52, size.height * 0.48)
      ..lineTo(size.width * 0.76, size.height * 0.30)
      ..lineTo(size.width, size.height * 0.52)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(far, Paint()..color = const Color(0xFF8AB5CE));

    final near = Path()
      ..moveTo(0, size.height * 0.68)
      ..quadraticBezierTo(
        size.width * 0.22,
        size.height * 0.46,
        size.width * 0.46,
        size.height * 0.66,
      )
      ..quadraticBezierTo(
        size.width * 0.74,
        size.height * 0.44,
        size.width,
        size.height * 0.64,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(near, Paint()..color = const Color(0xFF2D6A4F));

    final lake = Rect.fromLTWH(
      0,
      size.height * 0.69,
      size.width,
      size.height * 0.31,
    );
    canvas.drawRect(
      lake,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFF56B4B8), Color(0xFF1F7A8C)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(lake),
    );
  }

  @override
  bool shouldRepaint(covariant _FallbackMountainPainter oldDelegate) => false;
}

class _AtmosphereLayerPainter extends CustomPainter {
  final double progress;

  _AtmosphereLayerPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final phase = progress * math.pi * 2;

    // Glowing morning sun aligned with the upper-left sky sun
    final sunCenter = Offset(w * 0.20, h * 0.17);
    final pulse = 1.0 + math.sin(phase * 2) * 0.08;
    final sunPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              Colors.white.withValues(alpha: 0.85),
              const Color(0xFFFFF4C2).withValues(alpha: 0.48),
              const Color(0xFFFFE7A3).withValues(alpha: 0.18),
              Colors.transparent,
            ],
            stops: const [0.0, 0.26, 0.56, 1.0],
          ).createShader(
            Rect.fromCircle(
              center: sunCenter,
              radius: math.min(w, h) * 0.34 * pulse,
            ),
          );
    canvas.drawCircle(
      sunCenter,
      math.min(w, h) * 0.34 * pulse,
      sunPaint,
    );

    // Subtle warm sunlit rays fanning softly downward-right
    final rayOpacity = 0.075 + math.sin(phase * 3) * 0.025;
    for (var i = 0; i < 4; i++) {
      final angle = 0.26 + i * 0.18 + math.sin(phase + i) * 0.015;
      final rayLen = h * 0.95;
      final spread = 0.055 + (i % 2) * 0.02;
      final ray = Path()
        ..moveTo(sunCenter.dx, sunCenter.dy)
        ..lineTo(
          sunCenter.dx + math.cos(angle - spread) * rayLen,
          sunCenter.dy + math.sin(angle - spread) * rayLen,
        )
        ..lineTo(
          sunCenter.dx + math.cos(angle + spread) * rayLen,
          sunCenter.dy + math.sin(angle + spread) * rayLen,
        )
        ..close();
      canvas.drawPath(
        ray,
        Paint()
          ..shader = LinearGradient(
            colors: [
              const Color(0xFFFFFBE6).withValues(alpha: rayOpacity),
              Colors.transparent,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(Offset.zero & size),
      );
    }

    // Soft drifting cream-colored clouds moving horizontally across the sky
    // Integer turn counts ensure seamless wrap-around with zero jump at loop end.
    final clouds = [
      (0.16, 1.0, 1.05, 0.42, 0.12),
      (0.22, 1.0, 0.90, 0.34, 0.56),
      (0.30, 2.0, 0.78, 0.28, 0.34),
      (0.26, 2.0, 0.70, 0.22, 0.78),
      (0.35, 1.0, 0.66, 0.20, 0.90),
    ];
    for (final (yFrac, speedTurns, scale, alpha, offset) in clouds) {
      final cycle = (progress * speedTurns + offset) % 1.0;
      final travel = -0.18 + cycle * 1.36;
      _drawCloud(
        canvas,
        Offset(w * travel, h * yFrac),
        scale: scale * (w < 600 ? 0.68 : 1.0),
        opacity: alpha,
      );
    }

    // Soft drifting morning mist layer along foothills
    final mistX = math.sin(phase) * w * 0.04;
    final mistRect = Rect.fromLTWH(
      -w * 0.1 + mistX,
      h * 0.48,
      w * 1.2,
      h * 0.18,
    );
    canvas.drawRect(
      mistRect,
      Paint()
        ..shader = LinearGradient(
          colors: [
            Colors.transparent,
            const Color(0xFFF3FBF7).withValues(alpha: 0.26),
            Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(mistRect),
    );

    // Delicate soaring distant birds gently gliding across the sky
    final birdSpecs = [
      (0.18, 10.0, 0.22),
      (0.15, 8.5, 0.26),
      (0.20, 7.5, 0.31),
    ];
    final birdPaint = Paint()
      ..color = LandingPalette.darkGreen.withValues(alpha: 0.42)
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (final (by, wing, birdOffset) in birdSpecs) {
      final cycle = (progress * 1.0 + birdOffset) % 1.0;
      final cx = w * (1.12 - cycle * 1.24);
      final cy = h * by + math.sin(phase * 3 + birdOffset * 18) * 6;
      final flap = math.sin(phase * 8 + birdOffset * 28) * 4.5;
      final bird = Path()
        ..moveTo(cx - wing, cy - flap)
        ..quadraticBezierTo(cx - wing * 0.45, cy - wing * 0.45, cx, cy)
        ..quadraticBezierTo(
          cx + wing * 0.45,
          cy - wing * 0.45,
          cx + wing,
          cy - flap,
        );
      canvas.drawPath(bird, birdPaint);
    }
  }

  void _drawCloud(
    Canvas canvas,
    Offset center, {
    required double scale,
    required double opacity,
  }) {
    final paint = Paint()
      ..color = const Color(0xFFFFFCF3).withValues(alpha: opacity)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 140 * scale, height: 38 * scale),
      paint,
    );
    canvas.drawCircle(
      center + Offset(-36 * scale, -10 * scale),
      26 * scale,
      paint,
    );
    canvas.drawCircle(
      center + Offset(4 * scale, -18 * scale),
      32 * scale,
      paint,
    );
    canvas.drawCircle(
      center + Offset(40 * scale, -8 * scale),
      24 * scale,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _AtmosphereLayerPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _ForegroundNaturePainter extends CustomPainter {
  final double progress;

  _ForegroundNaturePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final phase = progress * math.pi * 2;

    // Gentle sunlit water shimmer ripples on the calm lake band
    for (var i = 0; i < 10; i++) {
      final y = h * (0.68 + (i % 5) * 0.036);
      final drift = math.sin(phase * 4 + i * 1.4) * 18;
      final x = w * (0.24 + (i * 0.062)) + drift;
      final shimmerW = 28.0 + (i % 3) * 16.0;
      final alpha = 0.16 + 0.14 * (0.5 + 0.5 * math.sin(phase * 6 + i));
      canvas.drawLine(
        Offset(x, y),
        Offset(x + shimmerW, y),
        Paint()
          ..color = const Color(0xFFFFFBE8).withValues(alpha: alpha)
          ..strokeWidth = 1.6
          ..strokeCap = StrokeCap.round,
      );
    }

    // Swaying meadow grass blades framing bottom-left & bottom-right banks
    final grassPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 18; i++) {
      final onLeft = i < 9;
      final localIdx = i % 9;
      final baseX = onLeft
          ? w * (0.015 + localIdx * 0.022)
          : w * (0.80 + localIdx * 0.022);
      final baseY = h - 42;
      final bladeH = 18.0 + (localIdx % 3) * 11.0;
      final sway = math.sin(phase * 4 + i * 0.7) * 6.5;
      grassPaint
        ..color =
            (localIdx.isEven ? LandingPalette.freshGreen : LandingPalette.lime)
                .withValues(alpha: 0.45)
        ..strokeWidth = 2.0;
      final blade = Path()
        ..moveTo(baseX, baseY)
        ..quadraticBezierTo(
          baseX + sway * 0.5,
          baseY - bladeH * 0.55,
          baseX + sway + (onLeft ? 5 : -5),
          baseY - bladeH,
        );
      canvas.drawPath(blade, grassPaint);
    }

    // Floating environmental pollen / sunlit bokeh particles
    for (var i = 0; i < 18; i++) {
      final seed = i * 1.73;
      final px =
          ((seed * 0.37 + progress * (i.isEven ? 1 : 2) * 0.25) % 1.0) * w;
      final py = ((1.0 - (progress * 2.0 + seed * 0.29) % 1.0)) * h * 0.85;
      final radius = 1.8 + (i % 3) * 1.4;
      final alpha = 0.22 + 0.22 * (0.5 + 0.5 * math.sin(phase * 5 + seed));
      canvas.drawCircle(
        Offset(px, py),
        radius,
        Paint()
          ..color = (i % 3 == 0 ? LandingPalette.lime : const Color(0xFFFFFCE6))
              .withValues(alpha: alpha),
      );
    }

    // Floating tumbling leaves gently drifting across the air (seamless loop)
    final leafSpecs = [
      (0.14, 1.0, 1.0, 0.02, LandingPalette.freshGreen),
      (0.28, 0.82, 2.0, 0.24, LandingPalette.lime),
      (0.42, 0.95, 1.0, 0.48, LandingPalette.freshGreen),
      (0.18, 0.78, 2.0, 0.67, const Color(0xFF16A34A)),
      (0.54, 0.90, 1.0, 0.15, LandingPalette.lime),
      (0.36, 0.74, 2.0, 0.39, LandingPalette.freshGreen),
      (0.62, 0.85, 1.0, 0.81, const Color(0xFF15803D)),
      (0.48, 0.72, 1.0, 0.59, LandingPalette.lime),
      (0.22, 0.80, 2.0, 0.90, LandingPalette.freshGreen),
    ];
    for (final (baseY, sc, speed, seedOffset, color) in leafSpecs) {
      final cycle = (progress * speed + seedOffset) % 1.0;
      final x = w * (-0.06 + cycle * 1.12);
      final y = h * (baseY + math.sin(phase * 3 + seedOffset * 14) * 0.045);
      final rot =
          math.sin(phase * 4 + seedOffset * 12) * 0.65 +
          math.sin(cycle * math.pi * 2) * 0.8;
      _drawLeaf(canvas, Offset(x, y), scale: sc, angle: rot, color: color);
    }
  }

  void _drawLeaf(
    Canvas canvas,
    Offset pos, {
    required double scale,
    required double angle,
    required Color color,
  }) {
    canvas.save();
    canvas.translate(pos.dx, pos.dy);
    canvas.rotate(angle);
    canvas.scale(scale);
    final leaf = Path()
      ..moveTo(0, -10)
      ..quadraticBezierTo(9, -2, 0, 10)
      ..quadraticBezierTo(-9, -2, 0, -10)
      ..close();
    canvas.drawPath(leaf, Paint()..color = color.withValues(alpha: 0.85));
    canvas.drawLine(
      const Offset(0, -7),
      const Offset(0, 8),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.45)
        ..strokeWidth = 0.9,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ForegroundNaturePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _OrganicWavePainter extends CustomPainter {
  const _OrganicWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    // Soft translucent misty upper wave crest
    final backWave = Path()
      ..moveTo(0, size.height * 0.48)
      ..cubicTo(
        size.width * 0.22,
        size.height * 0.05,
        size.width * 0.40,
        size.height * 0.72,
        size.width * 0.62,
        size.height * 0.42,
      )
      ..cubicTo(
        size.width * 0.78,
        size.height * 0.18,
        size.width * 0.90,
        size.height * 0.30,
        size.width,
        size.height * 0.22,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      backWave,
      Paint()..color = LandingPalette.offWhite.withValues(alpha: 0.72),
    );

    // Crisp foreground `#F8FAF7` hill wave matching the reference image
    final frontWave = Path()
      ..moveTo(0, size.height * 0.38)
      ..cubicTo(
        size.width * 0.24,
        size.height * 0.12,
        size.width * 0.36,
        size.height * 0.84,
        size.width * 0.56,
        size.height * 0.58,
      )
      ..cubicTo(
        size.width * 0.75,
        size.height * 0.32,
        size.width * 0.88,
        size.height * 0.12,
        size.width,
        size.height * 0.36,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(frontWave, Paint()..color = LandingPalette.offWhite);
  }

  @override
  bool shouldRepaint(covariant _OrganicWavePainter oldDelegate) => false;
}

/// Floating frosted-glass circular environmental icon bubble for the hero.
class FloatingEcoBubble extends StatefulWidget {
  final IconData icon;
  final Color iconColor;
  final double size;
  final double phaseOffset;
  final double scrollOffset;
  final double parallaxFactor;

  const FloatingEcoBubble({
    super.key,
    required this.icon,
    required this.iconColor,
    this.size = 64,
    this.phaseOffset = 0,
    this.scrollOffset = 0,
    this.parallaxFactor = 0.08,
  });

  @override
  State<FloatingEcoBubble> createState() => _FloatingEcoBubbleState();
}

class _FloatingEcoBubbleState extends State<FloatingEcoBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bob;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _bob = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disable = MediaQuery.disableAnimationsOf(context);
    if (disable != _reduceMotion) {
      _reduceMotion = disable;
      if (_reduceMotion) {
        _bob.stop();
        _bob.value = 0;
      } else {
        _bob.repeat();
      }
    } else if (!_reduceMotion && !_bob.isAnimating) {
      _bob.repeat();
    }
  }

  @override
  void dispose() {
    _bob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pOffset = _reduceMotion
        ? 0.0
        : -widget.scrollOffset.clamp(0.0, 800.0) * widget.parallaxFactor;
    return AnimatedBuilder(
      animation: _bob,
      builder: (context, child) {
        final dy = _reduceMotion
            ? 0.0
            : math.sin((_bob.value + widget.phaseOffset) * math.pi * 2) * 8.0;
        return Transform.translate(
          offset: Offset(0, dy + pOffset),
          child: child,
        );
      },
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.72),
                  Colors.white.withValues(alpha: 0.34),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.85),
                width: 1.6,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.iconColor.withValues(alpha: 0.22),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              widget.icon,
              size: widget.size * 0.48,
              color: widget.iconColor,
            ),
          ),
        ),
      ),
    );
  }
}

/// Pill CTA button with subtle hover lift and emerald glow effect.
class GlowingCtaButton extends StatefulWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String label;
  final bool primary;
  final IconData? trailingIcon;

  const GlowingCtaButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    this.primary = true,
    this.trailingIcon,
  });

  @override
  State<GlowingCtaButton> createState() => _GlowingCtaButtonState();
}

class _GlowingCtaButtonState extends State<GlowingCtaButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final primary = widget.primary;
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: disableMotion
              ? Duration.zero
              : const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(
            0,
            !disableMotion && _hovered ? -2.5 : 0,
            0,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: primary
                ? LinearGradient(
                    colors: _hovered
                        ? const [Color(0xFF16A34A), Color(0xFF22C55E)]
                        : const [
                            LandingPalette.forestGreen,
                            LandingPalette.freshGreen,
                          ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: primary
                ? null
                : Colors.white.withValues(alpha: _hovered ? 0.94 : 0.80),
            border: Border.all(
              color: primary
                  ? LandingPalette.lime.withValues(alpha: _hovered ? 0.9 : 0.55)
                  : Colors.white.withValues(alpha: 0.92),
              width: 1.5,
            ),
            boxShadow: [
              if (primary)
                BoxShadow(
                  color: LandingPalette.freshGreen.withValues(
                    alpha: _hovered ? 0.52 : 0.34,
                  ),
                  blurRadius: _hovered ? 28 : 18,
                  spreadRadius: _hovered ? 2 : 0,
                  offset: const Offset(0, 6),
                )
              else
                BoxShadow(
                  color: LandingPalette.darkGreen.withValues(
                    alpha: _hovered ? 0.14 : 0.08,
                  ),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 19,
                color: primary ? Colors.white : LandingPalette.darkGreen,
              ),
              const SizedBox(width: 9),
              Text(
                widget.label,
                style: TextStyle(
                  color: primary ? Colors.white : LandingPalette.darkGreen,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.1,
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 7),
                Icon(
                  widget.trailingIcon,
                  size: 18,
                  color: primary ? Colors.white : LandingPalette.darkGreen,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Staggered hero entrance wrapper (fade + subtle slide-up).
class HeroEntrance extends StatefulWidget {
  final Duration delay;
  final Duration duration;
  final double offsetY;
  final Widget child;

  const HeroEntrance({
    super.key,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 680),
    this.offsetY = 24,
    required this.child,
  });

  @override
  State<HeroEntrance> createState() => _HeroEntranceState();
}

class _HeroEntranceState extends State<HeroEntrance> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    if (disableMotion) return widget.child;
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: widget.duration,
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : Offset(0, widget.offsetY / 100),
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// Animated integer statistics counter.
class AnimatedStatCounter extends StatelessWidget {
  final int value;
  final String suffix;
  final TextStyle style;

  const AnimatedStatCounter({
    super.key,
    required this.value,
    this.suffix = '',
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context) || value <= 0) {
      return Text('$value$suffix', style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value.toDouble()),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeOutCubic,
      builder: (context, val, _) => Text('${val.round()}$suffix', style: style),
    );
  }
}

/// Intersection-Observer-style scroll reveal that fades and slides up once
/// when the widget enters the viewport.
class ScrollReveal extends StatefulWidget {
  final ScrollController scrollController;
  final Duration delay;
  final Duration duration;
  final double offsetY;
  final Widget child;

  const ScrollReveal({
    super.key,
    required this.scrollController,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 620),
    this.offsetY = 26,
    required this.child,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal> {
  final GlobalKey _key = GlobalKey();
  bool _revealed = false;
  bool _scheduled = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_checkVisibility);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_checkVisibility);
    super.dispose();
  }

  void _checkVisibility() {
    if (_revealed || _scheduled || !mounted) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      setState(() => _revealed = true);
      return;
    }
    final ctx = _key.currentContext;
    if (ctx == null) return;
    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final viewportH = MediaQuery.sizeOf(context).height;
    if (top < viewportH * 0.94) {
      _scheduled = true;
      Future<void>.delayed(widget.delay, () {
        if (mounted) setState(() => _revealed = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    if (disableMotion) return widget.child;
    return KeyedSubtree(
      key: _key,
      child: AnimatedOpacity(
        opacity: _revealed ? 1 : 0,
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: widget.duration,
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(
            0,
            _revealed ? 0 : widget.offsetY,
            0,
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Interactive hover lift card with soft emerald glow border.
class HoverLiftCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final double borderRadius;

  const HoverLiftCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(20),
    this.color,
    this.borderRadius = 20,
  });

  @override
  State<HoverLiftCard> createState() => _HoverLiftCardState();
}

class _HoverLiftCardState extends State<HoverLiftCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final disableMotion = MediaQuery.disableAnimationsOf(context);
    final card = AnimatedContainer(
      duration: disableMotion
          ? Duration.zero
          : const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(
        0,
        !disableMotion && _hovered ? -5 : 0,
        0,
      ),
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.color ?? Colors.white,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: _hovered
              ? LandingPalette.freshGreen.withValues(alpha: 0.55)
              : const Color(0xFFDCE6D9),
          width: _hovered ? 1.4 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: LandingPalette.forestGreen.withValues(
              alpha: _hovered ? 0.13 : 0.05,
            ),
            blurRadius: _hovered ? 26 : 16,
            offset: Offset(0, _hovered ? 12 : 6),
          ),
        ],
      ),
      child: widget.child,
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: widget.onTap == null
          ? card
          : GestureDetector(onTap: widget.onTap, child: card),
    );
  }
}
