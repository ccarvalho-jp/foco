import 'package:flutter/material.dart';

import '../common/widgets/empty_state.dart';

/// Weekly progress. Aggregation and charts land in T20/T21.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.insights_outlined,
      title: 'Progresso da semana',
      message:
          'Minutos por disciplina, tarefas concluídas e a sequência de '
          'dias estudando.',
    );
  }
}
