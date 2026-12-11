import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/motion.dart';
import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
import '../../core/ids.dart';
import '../../domain/models/discipline.dart';

/// Opens the create/edit discipline sheet (RN3.1).
Future<void> showDisciplineForm(BuildContext context, {Discipline? existing}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    sheetAnimationStyle: motionSafeAnimationStyle(context),
    builder: (BuildContext _) => _DisciplineForm(existing: existing),
  );
}

/// Human names for [FocoColors.disciplinePalette], announced by TalkBack.
const List<String> _colorNames = <String>[
  'Terracota',
  'Verde-água',
  'Ameixa',
  'Ocre',
  'Oliva',
  'Vinho',
  'Azul-tinta',
  'Musgo',
];

class _DisciplineForm extends ConsumerStatefulWidget {
  const _DisciplineForm({this.existing});

  final Discipline? existing;

  @override
  ConsumerState<_DisciplineForm> createState() => _DisciplineFormState();
}

class _DisciplineFormState extends ConsumerState<_DisciplineForm> {
  late final TextEditingController _name = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  late final TextEditingController _teacher = TextEditingController(
    text: widget.existing?.teacher ?? '',
  );
  late int _colorValue =
      widget.existing?.colorValue ??
      FocoColors.disciplinePalette.first.toARGB32();

  @override
  void dispose() {
    _name.dispose();
    _teacher.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final String name = _name.text.trim();
    if (name.isEmpty) {
      showStatusMessage(context, 'Dê um nome à disciplina.');
      return;
    }
    final DateTime now = ref.read(clockProvider).now();
    final String? teacher = _teacher.text.trim().isEmpty
        ? null
        : _teacher.text.trim();
    final Discipline discipline =
        widget.existing?.copyWith(
          name: name,
          colorValue: _colorValue,
          teacher: () => teacher,
          updatedAt: now,
        ) ??
        Discipline(
          id: newId(),
          name: name,
          colorValue: _colorValue,
          teacher: teacher,
          createdAt: now,
          updatedAt: now,
        );
    await ref.read(disciplineRepositoryProvider).upsert(discipline);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool editing = widget.existing != null;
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
              editing ? 'Editar disciplina' : 'Nova disciplina',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: FocoSpacing.lg),
            TextField(
              controller: _name,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: FocoSpacing.md),
            TextField(
              controller: _teacher,
              decoration: const InputDecoration(
                labelText: 'Professor (opcional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: FocoSpacing.lg),
            Text('Cor', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: FocoSpacing.sm),
            Wrap(
              spacing: FocoSpacing.sm,
              runSpacing: FocoSpacing.sm,
              children: FocoColors.disciplinePalette.indexed.map((
                (int, Color) entry,
              ) {
                final (int index, Color color) = entry;
                final int value = color.toARGB32();
                final bool selected = value == _colorValue;
                final String name = index < _colorNames.length
                    ? _colorNames[index]
                    : 'Cor ${index + 1}';
                return Semantics(
                  container: true,
                  button: true,
                  label: 'Cor $name',
                  selected: selected,
                  onTap: () => setState(() => _colorValue = value),
                  excludeSemantics: true,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => setState(() => _colorValue = value),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: selected
                            ? Border.all(
                                color: Theme.of(context).colorScheme.onSurface,
                                width: 3,
                              )
                            : null,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: FocoSpacing.xl),
            FilledButton(
              onPressed: _save,
              child: Text(editing ? 'Salvar' : 'Adicionar disciplina'),
            ),
          ],
        ),
      ),
    );
  }
}
