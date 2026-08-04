import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../core/router/routes.dart';
import '../../core/theme/nubi_colors.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child});

  final Widget child;

  static const _tabs = <_ShellTab>[
    _ShellTab(NubiRoutes.home, PhosphorIconsRegular.house, PhosphorIconsFill.house, 'Inicio'),
    _ShellTab(NubiRoutes.transactions, PhosphorIconsRegular.receipt, PhosphorIconsFill.receipt, 'Movimientos'),
    _ShellTab(NubiRoutes.month, PhosphorIconsRegular.calendarCheck, PhosphorIconsFill.calendarCheck, 'Mi mes'),
    _ShellTab(NubiRoutes.goals, PhosphorIconsRegular.target, PhosphorIconsFill.target, 'Metas'),
    _ShellTab(NubiRoutes.more, PhosphorIconsRegular.dotsThree, PhosphorIconsFill.dotsThree, 'Más'),
  ];

  int _indexFor(String location) {
    for (var i = 0; i < _tabs.length; i++) {
      if (location.startsWith(_tabs[i].path)) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final currentIndex = _indexFor(location);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (i) => context.go(_tabs[i].path),
        indicatorColor: NubiColors.primary.withValues(alpha: 0.15),
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: Icon(tab.icon, size: 22),
              selectedIcon: Icon(tab.iconActive, color: NubiColors.primary, size: 22),
              label: tab.label,
            ),
        ],
      ),
    );
  }
}

class _ShellTab {
  const _ShellTab(this.path, this.icon, this.iconActive, this.label);
  final String path;
  final IconData icon;
  final IconData iconActive;
  final String label;
}