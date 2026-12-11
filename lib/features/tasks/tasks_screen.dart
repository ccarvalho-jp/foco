import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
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
    final DateTime now = ref.watch(clockProvider).now();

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
                final int pending =
                    list.where((Task t) => !t.isDone).length;
                final int overdue =
                    list.where((Task t) => t.isOverdue(now)).length;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _TodayHeader(now: now, pending: pending, overdue: overdue),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.only(bottom: 96),
                        itemCount: list.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (BuildContext context, int index) {
                          return TaskTile(
                            task: list[index],
                            disciplines: disciplines,
                          );
                        },
                      ),
                    ),
                  ],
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

/// Cabeçalho do dia: data por extenso (serifada) e resumo do que há por fazer.
class _TodayHeader extends StatelessWidget {
  const _TodayHeader({
    required this.now,
    required this.pending,
    required this.overdue,
  });

  final DateTime now;
  final int pending;
  final int overdue;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final String summary = overdue > 0
        ? '$pending pendentes · $overdue em atraso'
        : '$pending pendentes';
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        FocoSpacing.lg,
        FocoSpacing.md,
        FocoSpacing.lg,
        FocoSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(_dateLabel(now), style: theme.textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(
            summary,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

String _dateLabel(DateTime now) {
  const List<String> weekdays = <String>[
    'segunda-feira',
    'terça-feira',
    'quarta-feira',
    'quinta-feira',
    'sexta-feira',
    'sábado',
    'domingo',
  ];
  const List<String> months = <String>[
    'janeiro',
    'fevereiro',
    'março',
    'abril',
    'maio',
    'junho',
    'julho',
    'agosto',
    'setembro',
    'outubro',
    'novembro',
    'dezembro',
  ];
  return '${weekdays[now.weekday - 1]}, ${now.day} de ${months[now.month - 1]}';
}