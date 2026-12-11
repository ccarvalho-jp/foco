import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/motion.dart';
import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
import '../../core/format/dates.dart';
import '../../core/ids.dart';
import '../../domain/models/discipline.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/task.dart';

/// Opens the create/edit task sheet (RN3.2). `dueAt` is optional.
Future<void> showTaskForm(
  BuildContext context, {
  Task? existing,
  String? initialDisciplineId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    sheetAnimationStyle: motionSafeAnimationStyle(context),
    builder: (BuildContext _) =>
        _TaskForm(existing: existing, initialDisciplineId: initialDisciplineId),
  );
}

class _TaskForm extends ConsumerStatefulWidget {
  const _TaskForm({this.existing, this.initialDisciplineId});

  final Task? existing;
  final String? initialDisciplineId;

  @override
  ConsumerState<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends ConsumerState<_TaskForm> {
  late final TextEditingController _title = TextEditingController(
    text: widget.existing?.title ?? '',
  );
  late String? _disciplineId =
      widget.existing?.disciplineId ?? widget.initialDisciplineId;
  late DateTime? _dueAt = widget.existing?.dueAt;
  late Priority _priority = widget.existing?.priority ?? Priority.medium;

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  Future<void> _pickDue() async {
    final DateTime now = ref.read(clockProvider).now();
    final DateTime initial = _dueAt ?? now;
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date == null || !mounted) {
      return;
    }
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    final TimeOfDay chosen = time ?? TimeOfDay.fromDateTime(initial);
    setState(() {
      _dueAt = DateTime(
        date.year,
        date.month,
        date.day,
        chosen.hour,
        chosen.minute,
      );
    });
  }

  Future<void> _save() async {
    final String title = _title.text.trim();
    if (title.isEmpty) {
      showStatusMessage(context, 'Dê um título à tarefa.');
      return;
    }
    final DateTime now = ref.read(clockProvider).now();
    final Task task =
        widget.existing?.copyWith(
          title: title,
          disciplineId: () => _disciplineId,
          dueAt: () => _dueAt,
          priority: _priority,
          updatedAt: now,
        ) ??
        Task(
          id: newId(),
          title: title,
          disciplineId: _disciplineId,
          dueAt: _dueAt,
          priority: _priority,
          status: TaskStatus.pending,
          createdAt: now,
          updatedAt: now,
        );
    try {
      await ref.read(taskRepositoryProvider).upsert(task);
      await ref.read(reminderCoordinatorProvider).rescheduleAll();
    } on Object {
      if (mounted) {
        showStatusMessage(
          context,
          'Não foi possível salvar a tarefa. Tente novamente.',
        );
      }
      return;
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _delete() async {
    final Task? existing = widget.existing;
    if (existing == null) {
      return;
    }
    try {
      await ref.read(taskRepositoryProvider).delete(existing.id);
      await ref.read(reminderCoordinatorProvider).rescheduleAll();
    } on Object {
      if (mounted) {
        showStatusMessage(
          context,
          'Não foi possível excluir a tarefa. Tente novamente.',
        );
      }
      return;
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool editing = widget.existing != null;
    final List<Discipline> disciplines =
        ref.watch(disciplinesProvider).valueOrNull ?? <Discipline>[];

    return Padding(
      padding: EdgeInsets.only(
        left: FocoSpacing.lg,
        right: FocoSpacing.lg,
        top: FocoSpacing.sm,
        bottom: MediaQuery.viewInsetsOf(context).bottom + FocoSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              editing ? 'Editar tarefa' : 'Nova tarefa',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: FocoSpacing.lg),
            TextField(
              controller: _title,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Título',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: FocoSpacing.md),
            DropdownButtonFormField<String?>(
              initialValue: _disciplineId,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Disciplina',
                border: OutlineInputBorder(),
              ),
              items: <DropdownMenuItem<String?>>[
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text('Sem disciplina'),
                ),
                ...disciplines.map(
                  (Discipline d) => DropdownMenuItem<String?>(
                    value: d.id,
                    child: Text(d.name),
                  ),
                ),
              ],
              onChanged: (String? value) =>
                  setState(() => _disciplineId = value),
            ),
            const SizedBox(height: FocoSpacing.md),
            OutlinedButton.icon(
              onPressed: _pickDue,
              icon: const Icon(Icons.event_outlined),
              label: Text(
                _dueAt == null
                    ? 'Definir prazo (opcional)'
                    : formatShortDateTime(_dueAt!),
              ),
            ),
            if (_dueAt != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => setState(() => _dueAt = null),
                  child: const Text('Remover prazo'),
                ),
              ),
            const SizedBox(height: FocoSpacing.md),
            Text('Prioridade', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: FocoSpacing.sm),
            SegmentedButton<Priority>(
              segments: const <ButtonSegment<Priority>>[
                ButtonSegment<Priority>(
                  value: Priority.low,
                  label: Text('Baixa'),
                ),
                ButtonSegment<Priority>(
                  value: Priority.medium,
                  label: Text('Média'),
                ),
                ButtonSegment<Priority>(
                  value: Priority.high,
                  label: Text('Alta'),
                ),
              ],
              selected: <Priority>{_priority},
              onSelectionChanged: (Set<Priority> selection) =>
                  setState(() => _priority = selection.first),
            ),
            const SizedBox(height: FocoSpacing.xl),
            FilledButton(
              onPressed: _save,
              child: Text(editing ? 'Salvar' : 'Adicionar tarefa'),
            ),
            if (editing)
              TextButton(
                onPressed: _delete,
                child: const Text('Excluir tarefa'),
              ),
          ],
        ),
      ),
    );
  }
}
