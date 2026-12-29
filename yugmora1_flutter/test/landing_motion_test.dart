// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yugmora1/widgets/landing_motion.dart';

void main() {
  testWidgets(
    'HeroLandscapeBackdrop, FloatingEcoBubble, GlowingCtaButton, AnimatedStatCounter & ScrollReveal render cleanly across desktop, tablet, and mobile',
    (tester) async {
      for (final size in const [
        Size(1440, 900),
        Size(768, 1024),
        Size(390, 844),
      ]) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final controller = ScrollController();
        var clicked = false;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                controller: controller,
                child: Column(
                  children: [
                    HeroLandscapeBackdrop(
                      scrollOffset: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const HeroEntrance(
                              delay: Duration(milliseconds: 50),
                              child: Text('GreenQuest AI'),
                            ),
                            if (size.width >= 1020)
                              const FloatingEcoBubble(
                                icon: Icons.recycling_rounded,
                                iconColor: LandingPalette.freshGreen,
                              ),
                            GlowingCtaButton(
                              onPressed: () => clicked = true,
                              icon: Icons.eco_rounded,
                              label: 'Start Your Journey',
                              trailingIcon: Icons.arrow_forward_rounded,
                            ),
                            const AnimatedStatCounter(
                              value: 12,
                              suffix: '+',
                              style: TextStyle(fontSize: 20),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 1200),
                    ScrollReveal(
                      scrollController: controller,
                      child: const HoverLiftCard(
                        child: Text('Below Fold Feature'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

        // Advance past hero entrance & counter animation
        await tester.pump(const Duration(milliseconds: 200));
        await tester.pump(const Duration(milliseconds: 1200));
        expect(find.text('GreenQuest AI'), findsOneWidget);
        expect(find.text('12+'), findsOneWidget);

        // CTA click fires cleanly
        await tester.tap(find.text('Start Your Journey'));
        await tester.pump();
        expect(clicked, isTrue);

        // Scroll to trigger ScrollReveal
        controller.jumpTo(1400);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 800));
        expect(find.text('Below Fold Feature'), findsOneWidget);

        expect(tester.takeException(), isNull);
        controller.dispose();
      }
    },
  );

  testWidgets('Honors reduced-motion preference', (tester) async {
    final controller = ScrollController();
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              controller: controller,
              child: HeroLandscapeBackdrop(
                scrollOffset: 100,
                child: Column(
                  children: [
                    const AnimatedStatCounter(
                      value: 25,
                      suffix: '',
                      style: TextStyle(fontSize: 18),
                    ),
                    ScrollReveal(
                      scrollController: controller,
                      child: const Text('Immediate Visible'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('25'), findsOneWidget);
    expect(find.text('Immediate Visible'), findsOneWidget);
    expect(tester.takeException(), isNull);
    controller.dispose();
  });
}
