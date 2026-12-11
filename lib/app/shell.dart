import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/pomodoro/pomodoro_mini_bar.dart';

/// App shell with the four primary destinations (RN3.1/RN3.3/RN3.5/RN3.9).
///
/// Settings lives outside the shell and is reached from the top bar.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const List<String> _titles = <String>[
    'Hoje',
    'Disciplinas',
    'Estudar',
    'Progresso',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[navigationShell.currentIndex]),
        actions: <Widget>[
          IconButton(
            onPressed: () => context.go('/configuracoes'),
            icon: const Icon(Icons.tune),
            tooltip: 'Ajustes',
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(child: navigationShell),
          const PomodoroMiniBar(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (int index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            selectedIcon: Icon(Icons.check_circle),
            label: 'Hoje',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Disciplinas',
          ),
          NavigationDestination(
            icon: Icon(Icons.timer_outlined),
            selectedIcon: Icon(Icons.timer),
            label: 'Estudar',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progresso',
          ),
        ],
      ),
    );
  }
}
