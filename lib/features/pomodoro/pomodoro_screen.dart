import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/motion.dart';
import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
import '../../domain/models/discipline.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/pomodoro_session.dart';
import '../../domain/services/pomodoro_machine.dart';

/// Pomodoro focus and short-break controls (T15–T17).
class PomodoroScreen extends ConsumerStatefulWidget {
  const PomodoroScreen({super.key});

  @override
  ConsumerState<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends ConsumerState<PomodoroScreen> {
  Timer? _ticker;
  String? _disciplineId;
  bool _completing = false;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {});
      unawaited(_completeIfExpired());
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _completeIfExpired() async {
    if (_completing) return;
    final PomodoroSession? session = ref
        .read(activePomodoroProvider)
        .valueOrNull;
    if (session == null ||
        !PomodoroMachine.isExpired(session, ref.read(clockProvider).now())) {
      return;
    }
    _completing = true;
    try {
      await ref.read(pomodoroControllerProvider).completePhase();
    } on Object {
      if (mounted) {
        showStatusMessage(
          context,
          'Não foi possível concluir a fase. Tente novamente.',
        );
      }
    } finally {
      _completing = false;
    }
  }

  Future<void> _start() => _guard(
    () =>
        ref.read(pomodoroControllerProvider).start(disciplineId: _disciplineId),
  );

  Future<void> _pause() =>
      _guard(() => ref.read(pomodoroControllerProvider).pause());

  Future<void> _resume() =>
      _guard(() => ref.read(pomodoroControllerProvider).resume());

  Future<void> _cancel() async {
    try {
      await ref.read(pomodoroControllerProvider).cancel();
      if (mounted) {
        showStatusMessage(context, 'Foco encerrado sem registrar minutos.');
      }
    } on Object {
      if (mounted) {
        showStatusMessage(
          context,
          'Não foi possível encerrar o foco. Tente novamente.',
        );
      }
    }
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on Object {
      if (mounted) {
        showStatusMessage(
          context,
          'Não foi possível atualizar o foco. Tente novamente.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<PomodoroSession?> active = ref.watch(
      activePomodoroProvider,
    );
    final List<Discipline> disciplines =
        ref.watch(disciplinesProvider).valueOrNull ?? <Discipline>[];
    final PomodoroSession? session = active.valueOrNull;
    final DateTime now = ref.watch(clockProvider).now();
    final Duration remaining = session?.remaining(now) ?? Duration.zero;
    final double progress = session == null || session.plannedMinutes <= 0
        ? 0
        : 1 - remaining.inSeconds / (session.plannedMinutes * 60);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(FocoSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  session?.phase == PomodoroPhase.rest ? 'Pausa' : 'Foco',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: FocoSpacing.xl),
                Semantics(
                  container: true,
                  label: 'Tempo restante',
                  value: _formatDuration(remaining),
                  excludeSemantics: true,
                  child: SizedBox(
                    width: 240,
                    height: 240,
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        SizedBox.expand(
                          child: CircularProgressIndicator(
                            value: progress.clamp(0, 1),
                            strokeWidth: 10,
                            strokeCap: StrokeCap.round,
                            backgroundColor: Theme.of(
                              context,
                            ).colorScheme.surfaceContainerHighest,
                          ),
                        ),
                        Text(
                          _formatDuration(remaining),
                          style: Theme.of(context).textTheme.displayMedium
                              ?.copyWith(
                                fontFeatures: const <FontFeature>[
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: FocoSpacing.xl),
                if (session == null) ...<Widget>[
                  DropdownButtonFormField<String?>(
                    initialValue: _disciplineId,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Disciplina (opcional)',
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
                  const SizedBox(height: FocoSpacing.lg),
                  FilledButton.icon(
                    onPressed: _start,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Iniciar foco'),
                  ),
                ] else ...<Widget>[
                  Text(
                    session.status == PomodoroStatus.paused
                        ? 'Pausado'
                        : 'Uma sessão por vez. Você pode pausar ou encerrar.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: FocoSpacing.lg),
                  FilledButton.icon(
                    onPressed: session.status == PomodoroStatus.running
                        ? _pause
                        : _resume,
                    icon: Icon(
                      session.status == PomodoroStatus.running
                          ? Icons.pause
                          : Icons.play_arrow,
                    ),
                    label: Text(
                      session.status == PomodoroStatus.running
                          ? 'Pausar'
                          : 'Retomar',
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _cancel,
                    icon: const Icon(Icons.stop),
                    label: const Text('Encerrar sem registrar foco'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  final int seconds = duration.inSeconds.clamp(0, 1 << 31).toInt();
  return '${(seconds ~/ 60).toString().padLeft(2, '0')}:'
      '${(seconds % 60).toString().padLeft(2, '0')}';
}
