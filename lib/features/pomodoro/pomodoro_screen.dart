import 'package:flutter/material.dart';

import '../common/widgets/empty_state.dart';

/// Pomodoro screen. The full timer and foreground service land in T15–T18.
class PomodoroScreen extends StatelessWidget {
  const PomodoroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.timer_outlined,
      title: 'Foco',
      message: 'Escolha uma disciplina e inicie uma sessão de 25 minutos.',
    );
  }
}
