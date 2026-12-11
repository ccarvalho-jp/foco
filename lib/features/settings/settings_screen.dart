import 'package:flutter/material.dart';

import '../common/widgets/empty_state.dart';

/// Settings. Goal, Pomodoro durations and reminders land in T12/T19.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: const EmptyState(
        icon: Icons.tune,
        title: 'Ajustes',
        message: 'Meta semanal, tempos do Pomodoro e lembretes ficam aqui.',
      ),
    );
  }
}
