import 'package:flutter/material.dart';

import '../common/widgets/empty_state.dart';

/// "Hoje" — the single task list. Real task rendering lands in T08/T09.
class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.check_circle_outline,
      title: 'Nenhuma tarefa ainda',
      message: 'As tarefas com prazo aparecem aqui, com as atrasadas no topo.',
    );
  }
}