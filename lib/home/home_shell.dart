import 'package:flutter/material.dart';

import '../core/widgets/common.dart';
import '../engagements/presentation/my_work_screen.dart';
import '../profiles/presentation/profile_screen.dart';
import '../projects/presentation/projects_screen.dart';

/// Bottom navigation (6.2.5). The notifications tab arrives in Sprint 2.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late int _tab = widget.initialTab;

  /// Each visit to a tab rebuilds it, so My work and Profile show fresh data (new certificates, statuses).
  final _visits = [0, 0, 0];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: IndexedStack(index: _tab, children: [
        ProjectsScreen(key: ValueKey('projects-${_visits[0]}')),
        MyWorkScreen(key: ValueKey('work-${_visits[1]}')),
        ProfileScreen(key: ValueKey('profile-${_visits[2]}')),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (tab) => setState(() {
          if (tab != _tab && tab != 0) _visits[tab]++;
          _tab = tab;
        }),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.work_outline), selectedIcon: const Icon(Icons.work), label: l10n.tabProjects),
          NavigationDestination(icon: const Icon(Icons.task_alt_outlined), selectedIcon: const Icon(Icons.task_alt), label: l10n.tabMyWork),
          NavigationDestination(icon: const Icon(Icons.person_outline), selectedIcon: const Icon(Icons.person), label: l10n.tabProfile),
        ],
      ),
    );
  }
}
