import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/motion.dart';
import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
import '../../domain/models/app_settings.dart';

/// Persistent user preferences (T19).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: ref
          .watch(settingsProvider)
          .when(
            loading: () => const Center(
              child: CircularProgressIndicator(semanticsLabel: 'Carregando'),
            ),
            error: (Object error, StackTrace stack) => Center(
              child: Semantics(
                liveRegion: true,
                child: const Text('Não foi possível carregar os ajustes.'),
              ),
            ),
            data: (AppSettings settings) => _SettingsForm(settings: settings),
          ),
    );
  }
}

class _SettingsForm extends ConsumerStatefulWidget {
  const _SettingsForm({required this.settings});

  final AppSettings settings;

  @override
  ConsumerState<_SettingsForm> createState() => _SettingsFormState();
}

class _SettingsFormState extends ConsumerState<_SettingsForm> {
  late final TextEditingController _goal = TextEditingController(
    text: widget.settings.weeklyGoalMinutes == null
        ? ''
        : (widget.settings.weeklyGoalMinutes! / 60).toStringAsFixed(1),
  );
  late final TextEditingController _focus = TextEditingController(
    text: widget.settings.focusMinutes.toString(),
  );
  late final TextEditingController _break = TextEditingController(
    text: widget.settings.breakMinutes.toString(),
  );
  late final TextEditingController _dayOffset = TextEditingController(
    text: widget.settings.dayBeforeOffsetMinutes.toString(),
  );
  late final TextEditingController _hourOffset = TextEditingController(
    text: widget.settings.hourBeforeOffsetMinutes.toString(),
  );
  late bool _remindDay = widget.settings.remindDayBefore;
  late bool _remindHour = widget.settings.remindHourBefore;

  @override
  void dispose() {
    _goal.dispose();
    _focus.dispose();
    _break.dispose();
    _dayOffset.dispose();
    _hourOffset.dispose();
    super.dispose();
  }

  int _integer(
    TextEditingController controller,
    String label, {
    int min = 1,
    int max = 180,
  }) {
    final int? value = int.tryParse(controller.text.trim());
    if (value == null || value < min || value > max) {
      throw FormatException('$label deve estar entre $min e $max.');
    }
    return value;
  }

  Future<void> _save() async {
    try {
      final String goalText = _goal.text.trim().replaceAll(',', '.');
      final double? hours = goalText.isEmpty ? null : double.tryParse(goalText);
      if (goalText.isNotEmpty &&
          (hours == null ||
              hours <= 0 ||
              hours > 168 ||
              (hours * 2 - (hours * 2).round()).abs() > 0.000001)) {
        throw const FormatException(
          'A meta deve ser múltipla de 0,5 h e até 168 h.',
        );
      }
      final DateTime now = ref.read(clockProvider).now().toUtc();
      final AppSettings updated = widget.settings.copyWith(
        weeklyGoalMinutes: () => hours == null ? null : (hours * 60).round(),
        focusMinutes: _integer(_focus, 'Foco'),
        breakMinutes: _integer(_break, 'Pausa'),
        remindDayBefore: _remindDay,
        remindHourBefore: _remindHour,
        dayBeforeOffsetMinutes: _integer(
          _dayOffset,
          'Antecedência diária',
          max: 43200,
        ),
        hourBeforeOffsetMinutes: _integer(
          _hourOffset,
          'Antecedência horária',
          max: 43200,
        ),
      );
      await ref.read(settingsRepositoryProvider).update(updated, now);
      await ref.read(reminderCoordinatorProvider).rescheduleAll();
      if (mounted) {
        showStatusMessage(context, 'Ajustes salvos.');
      }
    } on FormatException catch (error) {
      if (!mounted) return;
      showStatusMessage(context, error.message);
    } on Object {
      if (!mounted) return;
      showStatusMessage(
        context,
        'Não foi possível salvar os ajustes. Tente novamente.',
      );
    }
  }

  Future<void> _enableNotifications() async {
    try {
      final bool enabled = await ref
          .read(reminderCoordinatorProvider)
          .enableNotifications();
      if (!mounted) return;
      showStatusMessage(
        context,
        enabled
            ? 'Lembretes ativados.'
            : 'Permissão de notificação não concedida.',
      );
    } on Object {
      if (!mounted) return;
      showStatusMessage(
        context,
        'Não foi possível ativar os lembretes. Tente novamente.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppSettings settings = widget.settings;
    final ThemeData theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(FocoSpacing.lg),
      children: <Widget>[
        Text('Meta semanal', style: theme.textTheme.titleLarge),
        const SizedBox(height: FocoSpacing.sm),
        TextField(
          controller: _goal,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Horas por semana',
            helperText: 'Passo de 0,5 h. Deixe vazio para remover a meta.',
            suffixText: 'h',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: FocoSpacing.xl),
        Text('Pomodoro', style: theme.textTheme.titleLarge),
        const SizedBox(height: FocoSpacing.sm),
        Row(
          children: <Widget>[
            Expanded(
              child: TextField(
                controller: _focus,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Foco',
                  suffixText: 'min',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: FocoSpacing.md),
            Expanded(
              child: TextField(
                controller: _break,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Pausa',
                  suffixText: 'min',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: FocoSpacing.xl),
        Text('Lembretes', style: theme.textTheme.titleLarge),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Um dia antes'),
          value: _remindDay,
          onChanged: (bool value) => setState(() => _remindDay = value),
        ),
        TextField(
          controller: _dayOffset,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Antecedência (minutos)',
            border: OutlineInputBorder(),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Uma hora antes'),
          value: _remindHour,
          onChanged: (bool value) => setState(() => _remindHour = value),
        ),
        TextField(
          controller: _hourOffset,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Antecedência (minutos)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: FocoSpacing.md),
        if (!settings.notificationsEnabled)
          OutlinedButton.icon(
            onPressed: _enableNotifications,
            icon: const Icon(Icons.notifications_active_outlined),
            label: const Text('Ativar permissão de lembretes'),
          ),
        const SizedBox(height: FocoSpacing.lg),
        FilledButton(onPressed: _save, child: const Text('Salvar ajustes')),
      ],
    );
  }
}
