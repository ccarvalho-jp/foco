import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/motion.dart';
import '../../app/providers.dart';
import '../../domain/models/discipline.dart';
import '../common/widgets/discipline_stripe.dart';
import '../common/widgets/empty_state.dart';
import 'discipline_form_sheet.dart';

/// RN3.1/RN3.8 — disciplines list with create, edit and safe delete.
class DisciplinesScreen extends ConsumerWidget {
  const DisciplinesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<Discipline>> disciplines = ref.watch(
      disciplinesProvider,
    );

    return Scaffold(
      body: disciplines.when(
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
        data: (List<Discipline> list) {
          if (list.isEmpty) {
            return const EmptyState(
              icon: Icons.menu_book_outlined,
              title: 'Suas disciplinas',
              message:
                  'Toque em + para adicionar a primeira. Cada disciplina '
                  'ganha uma cor que acompanha tarefas e estatísticas.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 96),
            itemCount: list.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (BuildContext context, int index) {
              final Discipline d = list[index];
              return ListTile(
                leading: DisciplineStripe(
                  color: Color(d.colorValue),
                  height: 40,
                ),
                title: Text(d.name),
                subtitle: d.teacher == null ? null : Text(d.teacher!),
                onTap: () => showDisciplineForm(context, existing: d),
                trailing: PopupMenuButton<String>(
                  tooltip: 'Ações da disciplina',
                  onSelected: (String action) async {
                    if (action == 'edit') {
                      await showDisciplineForm(context, existing: d);
                    } else if (action == 'delete') {
                      await _confirmDelete(context, ref, d);
                    }
                  },
                  itemBuilder: (BuildContext context) =>
                      const <PopupMenuEntry<String>>[
                        PopupMenuItem<String>(
                          value: 'edit',
                          child: Text('Editar'),
                        ),
                        PopupMenuItem<String>(
                          value: 'delete',
                          child: Text('Excluir'),
                        ),
                      ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showDisciplineForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Disciplina'),
        tooltip: 'Adicionar disciplina',
      ),
    );
  }

  /// RN3.8 — deleting a discipline with pending tasks requires an explicit
  /// confirmation; the tasks move to "Sem disciplina" (history is kept).
  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Discipline discipline,
  ) async {
    final int pending = await ref
        .read(disciplineRepositoryProvider)
        .countPendingTasks(discipline.id);
    if (!context.mounted) {
      return;
    }

    final String message = pending == 0
        ? 'A disciplina será removida.'
        : '$pending tarefa(s) pendente(s) vão para "Sem disciplina". O '
              'histórico de estudo é mantido.';

    final bool? confirmed = await showDialog<bool>(
      context: context,
      animationStyle: motionSafeAnimationStyle(context),
      builder: (BuildContext ctx) => AlertDialog(
        title: Text('Excluir ${discipline.name}?'),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(disciplineRepositoryProvider).delete(discipline.id);
    }
  }
}
