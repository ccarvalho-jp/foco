import 'package:flutter/material.dart';

import '../common/widgets/empty_state.dart';

/// Disciplines list. CRUD lands in T07.
class DisciplinesScreen extends StatelessWidget {
  const DisciplinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.menu_book_outlined,
      title: 'Suas disciplinas',
      message: 'Cada disciplina ganha uma cor que acompanha tarefas e '
          'estatísticas.',
    );
  }
}