import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/theme/theme.dart';
import 'package:foco/app/theme/tokens.dart';
import 'package:foco/features/common/widgets/discipline_stripe.dart';
import 'package:foco/features/common/widgets/status_badge.dart';

void main() {
  test('light theme exposes the Foco accent as primary', () {
    expect(focoLightTheme.colorScheme.primary, FocoColors.accent);
  });

  testWidgets('MaterialApp carries the accent and renders the base widgets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: focoLightTheme,
        home: Builder(
          builder: (BuildContext context) {
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return Scaffold(
              body: Column(
                children: <Widget>[
                  const StatusBadge(label: 'Atrasada', tone: BadgeTone.danger),
                  DisciplineStripe(
                    color: scheme.primary,
                    height: FocoSpacing.xl,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );

    final BuildContext context = tester.element(find.byType(Scaffold));
    expect(Theme.of(context).colorScheme.primary, FocoColors.accent);
    expect(find.text('Atrasada'), findsOneWidget);
    expect(find.byType(DisciplineStripe), findsOneWidget);
  });

  testWidgets('DisciplineStripe keeps the requested width by default', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: focoLightTheme,
        home: const Scaffold(
          body: Center(
            child: DisciplineStripe(color: FocoColors.success, height: 24),
          ),
        ),
      ),
    );

    final Size size = tester.getSize(find.byType(DisciplineStripe));
    expect(size.width, 4);
    expect(size.height, 24);
  });

  testWidgets('StatusBadge uses the label as its accessible content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: StatusBadge(label: 'Concluída', tone: BadgeTone.success),
          ),
        ),
      ),
    );

    expect(find.text('Concluída'), findsOneWidget);
  });
}
