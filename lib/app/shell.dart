import 'package:material_ui/material_ui.dart';

import '../features/history/presentation/history_screen.dart';
import '../features/interests/presentation/interests_screen.dart';
import '../features/overview/presentation/overview_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/wrapped/presentation/wrapped_screen.dart';

/// A top-level destination of the navigation bar (ADR-013).
class AppDestination {
  const AppDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.body,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final Widget body;
}

const List<AppDestination> appDestinations = [
  AppDestination(
    label: 'Overview',
    icon: Icons.insights_outlined,
    selectedIcon: Icons.insights,
    body: OverviewScreen(),
  ),
  AppDestination(
    label: 'History',
    icon: Icons.history_outlined,
    selectedIcon: Icons.history,
    body: HistoryScreen(),
  ),
  AppDestination(
    label: 'Interests',
    icon: Icons.category_outlined,
    selectedIcon: Icons.category,
    body: InterestsScreen(),
  ),
  AppDestination(
    label: 'Wrapped',
    icon: Icons.auto_awesome_outlined,
    selectedIcon: Icons.auto_awesome,
    body: WrappedScreen(),
  ),
];

/// Navigation shell: four destinations in a Material 3 navigation bar, with
/// Settings in the top app bar (docs/UI_UX_SPEC.md §4).
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final destination = appDestinations[_index];
    return Scaffold(
      appBar: AppBar(
        title: Text(destination.label),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _index,
        children: [for (final d in appDestinations) d.body],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          for (final d in appDestinations)
            NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: d.label,
            ),
        ],
      ),
    );
  }
}
