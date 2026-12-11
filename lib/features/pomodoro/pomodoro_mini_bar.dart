import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
import '../../domain/models/enums.dart';
import '../../domain/models/pomodoro_session.dart';

/// Compact timer that remains visible while the user moves between tabs.
class PomodoroMiniBar extends ConsumerStatefulWidget {
  const PomodoroMiniBar({super.key});

  @override
  ConsumerState<PomodoroMiniBar> createState() => _PomodoroMiniBarState();
}

class _PomodoroMiniBarState extends ConsumerState<PomodoroMiniBar> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final PomodoroSession? session = ref
        .watch(activePomodoroProvider)
        .valueOrNull;
    if (session == null) return const SizedBox.shrink();
    final Duration remaining = session.remaining(
      ref.watch(clockProvider).now(),
    );
    final int seconds = remaining.inSeconds.clamp(0, 1 << 31).toInt();
    final String time =
        '${(seconds ~/ 60).toString().padLeft(2, '0')}:'
        '${(seconds % 60).toString().padLeft(2, '0')}';
    final String phase = session.phase == PomodoroPhase.focus
        ? 'Foco'
        : 'Pausa';

    final String status = session.status == PomodoroStatus.paused
        ? 'pausado'
        : 'em andamento';

    return Semantics(
      container: true,
      button: true,
      label: '$phase, $status, $time restantes. Abrir o Pomodoro.',
      onTap: () => context.go('/estudar'),
      excludeSemantics: true,
      child: Material(
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: InkWell(
          excludeFromSemantics: true,
          onTap: () => context.go('/estudar'),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: FocoSpacing.lg,
                vertical: 14,
              ),
              child: Row(
                children: <Widget>[
                  Icon(
                    session.status == PomodoroStatus.paused
                        ? Icons.pause_circle_outline
                        : Icons.timer_outlined,
                  ),
                  const SizedBox(width: FocoSpacing.md),
                  Expanded(child: Text('$phase em andamento')),
                  const SizedBox(width: FocoSpacing.sm),
                  Text(
                    time,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontFeatures: const <FontFeature>[
                        FontFeature.tabularFigures(),
                      ],
                    ),
                  ),
                  const SizedBox(width: FocoSpacing.sm),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
