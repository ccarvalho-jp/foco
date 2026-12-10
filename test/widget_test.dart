import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foco/app/app.dart';

void main() {
  testWidgets('app boots on the Hoje tab with the four destinations',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: FocoApp()));
    await tester.pumpAndSettle();

    expect(find.text('Hoje'), findsWidgets);
    expect(find.text('Disciplinas'), findsWidgets);
    expect(find.text('Estudar'), findsWidgets);
    expect(find.text('Progresso'), findsWidgets);
    expect(find.text('Nenhuma tarefa ainda'), findsOneWidget);
  });
}