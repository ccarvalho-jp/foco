import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/motion.dart';
import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../core/clock.dart';
import '../../core/time/tz.dart';
import '../../core/time/week_window.dart';
import '../../domain/models/app_settings.dart';
import '../../domain/models/discipline.dart';
import '../../domain/models/weekly_stats.dart';

/// Weekly goal, completed work, focus time and streak (T19–T22).
class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  bool _celebrating = false;

  @override
  Widget build(BuildContext context) {
    ref.listen(weeklyStatsProvider, (
      AsyncValue<WeeklyStats>? previous,
      AsyncValue<WeeklyStats> next,
    ) {
      final WeeklyStats? stats = next.valueOrNull;
      if (stats != null && (stats.goalProgress ?? 0) >= 1) {
        _celebrateOnce(stats);
      }
    });

    final AsyncValue<WeeklyStats> statsAsync = ref.watch(weeklyStatsProvider);
    final AppSettings? settings = ref.watch(settingsProvider).valueOrNull;
    final List<Discipline> disciplines =
        ref.watch(disciplinesProvider).valueOrNull ?? <Discipline>[];
    final DateTime now = ref.watch(clockProvider).now();
    final window = WeekWindow.of(now, ref.watch(tzLocationProvider));
    final DateTime lastDay = window.end.subtract(const Duration(days: 1));

    return Scaffold(
      body: statsAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(semanticsLabel: 'Carregando'),
        ),
        error: (Object error, StackTrace stack) => Center(
          child: Semantics(
            liveRegion: true,
            child: const Text('Não foi possível carregar seu progresso.'),
          ),
        ),
        data: (WeeklyStats stats) => ListView(
          padding: const EdgeInsets.all(FocoSpacing.lg),
          children: <Widget>[
            Text(
              'Semana de ${_date(window.start)} a ${_date(lastDay)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: FocoSpacing.lg),
            _GoalCard(stats: stats, settings: settings),
            const SizedBox(height: FocoSpacing.md),
            Row(
              children: <Widget>[
                Expanded(
                  child: _MetricCard(
                    title: 'Foco concluído',
                    value: '${stats.totalMinutes} min',
                    icon: Icons.timer_outlined,
                  ),
                ),
                const SizedBox(width: FocoSpacing.md),
                Expanded(
                  child: _MetricCard(
                    title: 'Tarefas',
                    value: '${stats.completedTasks}',
                    icon: Icons.task_alt,
                  ),
                ),
              ],
            ),
            const SizedBox(height: FocoSpacing.md),
            _MetricCard(
              title: 'Sequência atual',
              value:
                  '${stats.streakDays} ${stats.streakDays == 1 ? 'dia' : 'dias'}',
              icon: Icons.local_fire_department_outlined,
            ),
            const SizedBox(height: FocoSpacing.xl),
            Text(
              'Minutos por disciplina',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: FocoSpacing.sm),
            if (stats.minutesByDiscipline.isEmpty)
              const Text('Nenhuma sessão de foco concluída nesta semana.')
            else
              ...stats.minutesByDiscipline.map((DisciplineMinutes item) {
                final String label = _disciplineName(item, disciplines);
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(label),
                  trailing: Text('${item.minutes} min'),
                );
              }),
          ],
        ),
      ),
    );
  }

  Future<void> _celebrateOnce(WeeklyStats stats) async {
    if (_celebrating) return;
    _celebrating = true;
    try {
      final DateTime now = ref.read(clockProvider).now().toUtc();
      final window = WeekWindow.of(now, ref.read(tzLocationProvider));
      final AppSettings settings = await ref
          .read(settingsRepositoryProvider)
          .read(now);
      final DateTime? last = settings.lastCelebratedWeekStart;
      if (last != null && last.isAtSameMomentAs(window.start)) return;
      await ref
          .read(settingsRepositoryProvider)
          .update(
            settings.copyWith(lastCelebratedWeekStart: () => window.start),
            now,
          );
      if (mounted) {
        showStatusMessage(context, 'Meta semanal alcançada. Parabéns!');
      }
    } finally {
      _celebrating = false;
    }
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.stats, required this.settings});

  final WeeklyStats stats;
  final AppSettings? settings;

  @override
  Widget build(BuildContext context) {
    final int? goal = settings?.weeklyGoalMinutes;
    final double progress = goal == null || goal <= 0
        ? 0
        : (stats.totalMinutes / goal).clamp(0, 1).toDouble();
    final String label = goal == null || goal <= 0
        ? 'Defina uma meta semanal nos Ajustes.'
        : '${_hours(stats.totalMinutes)} h de ${_hours(goal)} h';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(FocoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Meta semanal', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: FocoSpacing.sm),
            Text(label),
            const SizedBox(height: FocoSpacing.md),
            if (goal != null)
              LinearProgressIndicator(
                value: progress,
                semanticsLabel: 'Progresso da meta semanal',
                semanticsValue: '${(progress * 100).round()}%',
              ),
            if (goal != null && stats.totalMinutes >= goal) ...<Widget>[
              const SizedBox(height: FocoSpacing.sm),
              const Text('Meta atingida nesta semana.'),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(FocoSpacing.md),
          child: Row(
            children: <Widget>[
              Icon(icon),
              const SizedBox(width: FocoSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(title, style: Theme.of(context).textTheme.bodySmall),
                    Text(value, style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _hours(int minutes) => (minutes / 60).toStringAsFixed(1);

String _disciplineName(
  DisciplineMinutes minutes,
  List<Discipline> disciplines,
) {
  final String? id = minutes.disciplineId;
  if (id == null) return 'Sem disciplina';
  for (final Discipline discipline in disciplines) {
    if (discipline.id == id) return discipline.name;
  }
  return 'Disciplina removida';
}

String _date(DateTime value) =>
    '${value.day.toString().padLeft(2, '0')}/${value.month.toString().padLeft(2, '0')}';
