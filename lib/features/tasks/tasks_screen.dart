import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../domain/models/discipline.dart';
import '../../domain/models/task.dart';
import '../common/widgets/empty_state.dart';
import 'reminders_banner.dart';
import 'task_form_sheet.dart';
import 'task_tile.dart';

/// "Hoje" — the single task list, ordered with overdue tasks on top (RN3.3).
class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Task>> tasks = ref.watch(tasksProvider);
    final List<Discipline> disciplines =
        ref.watch(disciplinesProvider).valueOrNull ?? <Discipline>[];

    return Scaffold(
      body: Column(
        children: <Widget>[
          const RemindersBanner(),
          Expanded(
            child: tasks.when(
              loading: () => const Center(
                child: CircularProgressIndicator(semanticsLabel: 'Carregando'),
              ),
              error: (Object error, StackTrace stack) => Semantics(
                liveRegion: true,
                child: const EmptyState(
                  icon: Icons.error_outline,
                  title: 'Não foi possível carregar',
                  message: 'Tente novamente em instantes.',
                ),
              ),
              data: (List<Task> list) {
                if (list.isEmpty) {
                  return const EmptyState(
                    icon: Icons.check_circle_outline,
                    title: 'Nenhuma tarefa ainda',
                    message:
                        'Toque em + para adicionar. As tarefas com prazo '
                        'aparecem aqui, com as atrasadas no topo.',
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: 96),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (BuildContext context, int index) {
                    return TaskTile(
                      task: list[index],
                      disciplines: disciplines,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showTaskForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Tarefa'),
        tooltip: 'Adicionar tarefa',
      ),
    );
  }
}
