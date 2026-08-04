import 'package:flutter/material.dart';

class NubiNavBar extends StatelessWidget {
  const NubiNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onSelected,
  });

  final List<NubiNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onSelected,
      destinations: [
        for (final item in items)
          NavigationDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.activeIcon ?? item.icon),
            label: item.label,
          ),
      ],
    );
  }
}

class NubiNavItem {
  const NubiNavItem({required this.icon, this.activeIcon, required this.label});
  final IconData icon;
  final IconData? activeIcon;
  final String label;
}