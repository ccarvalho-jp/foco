import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
import '../../core/format/dates.dart';
import '../../domain/models/discipline.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';
import '../common/widgets/discipline_stripe.dart';
import '../common/widgets/status_badge.dart';
import 'task_form_sheet.dart';

/// A single task row: discipline stripe, completion checkbox, title/meta and an
/// overdue badge. Status never relies on color alone (accessible label).
class TaskTile extends ConsumerWidget {
  const TaskTile({super.key, required this.task, required this.disciplines});

  final Task task;
  final List<Discipline> disciplines;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeData theme = Theme.of(context);
    final DateTime now = ref.watch(clockProvider).now();
    final bool overdue = task.isOverdue(now);

    Discipline? discipline;
    for (final Discipline d in disciplines) {
      if (d.id == task.disciplineId) {
        discipline = d;
        break;
      }
    }
    final Color stripeColor = discipline == null
        ? theme.colorScheme.outlineVariant
        : Color(discipline.colorValue);

    final String statusLabel = task.isDone
        ? 'Concluída'
        : (overdue ? 'Atrasada' : 'Pendente');
    final String disciplineLabel = discipline?.name ?? 'Sem disciplina';
    final List<String> meta = <String>[_priorityLabel(task.priority)];
    if (task.dueAt != null) {
      meta.add('Entrega ${formatShortDateTime(task.dueAt!)}');
    }
    meta.add(statusLabel);

    final String fullLabel =
        '$disciplineLabel, ${task.title}, ${meta.join(', ')}';

    return InkWell(
      // The row keeps a visual ripple, but semantics are declared explicitly
      // below so TalkBack reads one actionable node per control.
      excludeFromSemantics: true,
      onTap: () => showTaskForm(context, existing: task),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FocoSpacing.lg,
          vertical: FocoSpacing.sm,
        ),
        child: Row(
          children: <Widget>[
            DisciplineStripe(color: stripeColor, height: 48),
            const SizedBox(width: FocoSpacing.md),
            Semantics(
              container: true,
              label: 'Concluir ${task.title}',
              checked: task.isDone,
              onTap: () => _toggle(ref, now),
              excludeSemantics: true,
              child: Checkbox(
                value: task.isDone,
                onChanged: (_) => _toggle(ref, now),
              ),
            ),
            Expanded(
              child: Semantics(
                container: true,
                button: true,
                label: fullLabel,
                onTap: () => showTaskForm(context, existing: task),
                excludeSemantics: true,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: FocoSpacing.xs),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        task.title,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          decoration: task.isDone
                              ? TextDecoration.lineThrough
                              : null,
                          color: task.isDone
                              ? theme.colorScheme.onSurfaceVariant
                              : null,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        meta.join(' • '),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (overdue) ...<Widget>[
              const SizedBox(width: FocoSpacing.sm),
              const ExcludeSemantics(
                child: StatusBadge(label: 'Atrasada', tone: BadgeTone.danger),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _toggle(WidgetRef ref, DateTime now) async {
    final Task updated = task.isDone
        ? task.copyWith(
            status: TaskStatus.pending,
            completedAt: () => null,
            updatedAt: now,
          )
        : task.copyWith(
            status: TaskStatus.done,
            completedAt: () => now,
            updatedAt: now,
          );
    await ref.read(taskRepositoryProvider).upsert(updated);
    await ref.read(reminderCoordinatorProvider).rescheduleAll();
  }
}

String _priorityLabel(Priority priority) => switch (priority) {
  Priority.high => 'Alta',
  Priority.medium => 'Média',
  Priority.low => 'Baixa',
};
