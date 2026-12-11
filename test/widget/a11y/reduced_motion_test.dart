import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/motion.dart';
import 'package:foco/app/theme/theme.dart';

void main() {
  test('withReducedMotion disables page transitions and ripples', () {
    final ThemeData theme = withReducedMotion(
      focoLightTheme,
      reduceMotion: true,
    );

    expect(theme.pageTransitionsTheme.builders, isNotEmpty);
    for (final PageTransitionsBuilder builder
        in theme.pageTransitionsTheme.builders.values) {
      expect(builder.transitionDuration, Duration.zero);
      expect(builder.reverseTransitionDuration, Duration.zero);
    }
    expect(theme.splashFactory, same(NoSplash.splashFactory));
  });

  test('withReducedMotion is a no-op when motion is allowed', () {
    final ThemeData theme = withReducedMotion(
      focoLightTheme,
      reduceMotion: false,
    );
    expect(theme, same(focoLightTheme));
  });

  testWidgets('the app builder honours disableAnimations', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    bool? reduced;
    Duration? pageDuration;
    await tester.pumpWidget(
      MaterialApp(
        theme: focoLightTheme,
        builder: (BuildContext context, Widget? child) {
          reduced = reduceMotionOf(context);
          final ThemeData themed = withReducedMotion(
            Theme.of(context),
            reduceMotion: reduced!,
          );
          return Theme(
            data: themed,
            child: Builder(
              builder: (BuildContext context) {
                pageDuration = Theme.of(context)
                    .pageTransitionsTheme
                    .builders[TargetPlatform.android]
                    ?.transitionDuration;
                return child ?? const SizedBox.shrink();
              },
            ),
          );
        },
        home: const Text('início'),
      ),
    );

    expect(reduced, isTrue);
    expect(pageDuration, Duration.zero);
  });

  testWidgets('motionSafeAnimationStyle follows MediaQuery.disableAnimations', (
    WidgetTester tester,
  ) async {
    AnimationStyle? style;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: Builder(
          builder: (BuildContext context) {
            style = motionSafeAnimationStyle(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(style, AnimationStyle.noAnimation);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(),
        child: Builder(
          builder: (BuildContext context) {
            style = motionSafeAnimationStyle(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(style, isNull);
  });
}
