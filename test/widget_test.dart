import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/app.dart';

void main() {
  testWidgets('app boots and shows the Foco title', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: FocoApp()));

    expect(find.text('Foco'), findsWidgets);
  });
}
