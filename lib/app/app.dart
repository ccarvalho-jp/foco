import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'motion.dart';
import 'providers.dart';
import 'router.dart';
import 'theme/theme.dart';

/// Root widget of the Foco app.
class FocoApp extends ConsumerStatefulWidget {
  const FocoApp({super.key});

  @override
  ConsumerState<FocoApp> createState() => _FocoAppState();
}

class _FocoAppState extends ConsumerState<FocoApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_bootstrapReminders());
      unawaited(_recoverPomodoro());
    });
  }

  /// Rebuilds reminders on app start (RN3.4). Non-fatal if the platform plugin
  /// is unavailable (e.g. in tests without a fake).
  Future<void> _bootstrapReminders() async {
    try {
      await ref.read(reminderCoordinatorProvider).rescheduleAll();
    } on Object {
      // Reminders are a reinforcement; never block the app on them.
    }
  }

  Future<void> _recoverPomodoro() async {
    try {
      await ref.read(pomodoroControllerProvider).recover();
    } on Object {
      // No persisted session is the normal case; recovery cannot block launch.
    }
  }

  @override
  Widget build(BuildContext context) {
    final GoRouter router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Foco',
      debugShowCheckedModeBanner: false,
      theme: focoLightTheme,
      darkTheme: focoDarkTheme,
      themeMode: ThemeMode.system,
      locale: const Locale('pt', 'BR'),
      supportedLocales: const <Locale>[Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: router,
      // T24: honour the system "remove animations" switch for the whole app.
      builder: (BuildContext context, Widget? child) => Theme(
        data: withReducedMotion(
          Theme.of(context),
          reduceMotion: reduceMotionOf(context),
        ),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
