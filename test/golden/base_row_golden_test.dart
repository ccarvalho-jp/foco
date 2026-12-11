import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/theme/theme.dart';
import 'package:foco/app/theme/tokens.dart';
import 'package:foco/features/common/widgets/discipline_stripe.dart';
import 'package:foco/features/common/widgets/status_badge.dart';

void main() {
  testWidgets('base list row — light', (WidgetTester tester) async {
    await tester.pumpWidget(_app(Brightness.light));
    await expectLater(
      find.byType(_RowDemo),
      matchesGoldenFile('goldens/base_row_light.png'),
    );
  });

  testWidgets('base list row — dark', (WidgetTester tester) async {
    await tester.pumpWidget(_app(Brightness.dark));
    await expectLater(
      find.byType(_RowDemo),
      matchesGoldenFile('goldens/base_row_dark.png'),
    );
  });
}

Widget _app(Brightness brightness) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildFocoTheme(brightness),
    home: const Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(FocoSpacing.xl),
          child: SizedBox(width: 360, child: _RowDemo()),
        ),
      ),
    ),
  );
}

/// The "lombada + título + meta + selo" composition that every task row reuses.
class _RowDemo extends StatelessWidget {
  const _RowDemo();

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        const DisciplineStripe(color: FocoColors.accent, height: 56),
        const SizedBox(width: FocoSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text('Lista de cálculo', style: theme.textTheme.titleLarge),
              const SizedBox(height: FocoSpacing.xs),
              Text(
                'Entrega hoje, 18:00',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: FocoSpacing.sm),
        const StatusBadge(label: 'Atrasada', tone: BadgeTone.danger),
      ],
    );
  }
}
