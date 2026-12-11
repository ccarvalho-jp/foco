import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../app/theme/tokens.dart';
import '../../domain/models/app_settings.dart';

/// RN3.4 — when notifications are disabled, the deadline notice lives in the
/// task list itself. A quiet strip, not a modal; it disappears once permission
/// is granted.
class RemindersBanner extends ConsumerWidget {
  const RemindersBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppSettings? settings = ref.watch(settingsProvider).valueOrNull;
    if (settings == null || settings.notificationsEnabled) {
      return const SizedBox.shrink();
    }
    final ThemeData theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: FocoSpacing.md,
          vertical: FocoSpacing.xs,
        ),
        child: Row(
          children: <Widget>[
            Icon(
              Icons.notifications_off_outlined,
              size: 18,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: FocoSpacing.sm),
            Expanded(
              child: Text(
                'Lembretes desligados. As tarefas continuam aqui.',
                style: theme.textTheme.bodySmall,
              ),
            ),
            TextButton(
              onPressed: () => _enable(context, ref),
              child: const Text('Ativar'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _enable(BuildContext context, WidgetRef ref) async {
    final bool enabled = await ref
        .read(reminderCoordinatorProvider)
        .enableNotifications();
    if (!enabled && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Permissão de notificação não concedida.'),
        ),
      );
    }
  }
}
