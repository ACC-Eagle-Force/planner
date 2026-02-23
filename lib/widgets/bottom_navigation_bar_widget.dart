import 'dart:ui';
import 'package:flutter/material.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavigationItem> items;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final double? selectedFontSize;
  final double? unselectedFontSize;
  final Color? backgroundColor;
  final List<BoxShadow>? boxShadow;

  const BottomNavigationBarWidget({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    required this.items,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.selectedFontSize,
    this.unselectedFontSize,
    this.backgroundColor,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: backgroundColor ?? Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1.5,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.4),
                  Colors.white.withOpacity(0.1),
                ],
              ),
              boxShadow:
                  boxShadow ??
                  [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isSelected = index == selectedIndex;

                return _buildNavItem(item, isSelected, index);
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BottomNavigationItem item, bool isSelected, int index) {
    final color = isSelected
        ? (selectedItemColor ?? const Color(0xFF4682B4))
        : (unselectedItemColor ?? Colors.grey.shade500);

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              isSelected ? (item.activeIcon ?? item.icon) : item.icon,
              color: color,
              size: 26,
            ),
          ),
          if (isSelected) const SizedBox(height: 2),
          if (isSelected)
            Text(
              item.label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

class BottomNavigationItem {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final String? route;

  const BottomNavigationItem({
    required this.icon,
    this.activeIcon,
    required this.label,
    this.route,
  });

  BottomNavigationBarItem toBottomNavigationBarItem() {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      activeIcon: activeIcon != null ? Icon(activeIcon) : Icon(icon),
      label: label,
    );
  }
}

// Predefined navigation items for the app
class AppNavigationItems {
  static const List<BottomNavigationItem> defaultItems = [
    BottomNavigationItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home',
      route: '/home',
    ),
    BottomNavigationItem(
      icon: Icons.checklist_outlined,
      activeIcon: Icons.checklist,
      label: 'Tasks',
      route: '/tasks',
    ),
    BottomNavigationItem(
      icon: Icons.analytics_outlined,
      activeIcon: Icons.analytics,
      label: 'Stats',
      route: '/stats',
    ),
    BottomNavigationItem(
      icon: Icons.settings_outlined,
      activeIcon: Icons.settings,
      label: 'Settings',
      route: '/settings',
    ),
  ];

  static const List<BottomNavigationItem> plannerItems = [
    BottomNavigationItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home',
      route: '/home',
    ),
    BottomNavigationItem(
      icon: Icons.task_outlined,
      activeIcon: Icons.task,
      label: 'Tasks',
      route: '/tasks',
    ),
    BottomNavigationItem(
      icon: Icons.calendar_today_outlined,
      activeIcon: Icons.calendar_today,
      label: 'Calendar',
      route: '/calendar',
    ),
    BottomNavigationItem(
      icon: Icons.analytics_outlined,
      activeIcon: Icons.analytics,
      label: 'Analytics',
      route: '/analytics',
    ),
    BottomNavigationItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: 'Profile',
      route: '/profile',
    ),
  ];

  static const List<BottomNavigationItem> minimalItems = [
    BottomNavigationItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Home',
      route: '/home',
    ),
    BottomNavigationItem(
      icon: Icons.add_circle_outline,
      activeIcon: Icons.add_circle,
      label: 'Add',
      route: '/add',
    ),
    BottomNavigationItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: 'Profile',
      route: '/profile',
    ),
  ];
}

// Navigation controller for managing bottom navigation state
class BottomNavigationController extends ChangeNotifier {
  int _selectedIndex = 0;
  final List<BottomNavigationItem> _items;

  BottomNavigationController({
    List<BottomNavigationItem>? items,
    int initialIndex = 0,
  }) : _items = items ?? AppNavigationItems.defaultItems,
       _selectedIndex = initialIndex;

  int get selectedIndex => _selectedIndex;
  List<BottomNavigationItem> get items => _items;
  BottomNavigationItem get selectedItem => _items[_selectedIndex];

  void setSelectedIndex(int index) {
    if (index >= 0 && index < _items.length && index != _selectedIndex) {
      _selectedIndex = index;
      notifyListeners();
    }
  }

  void navigateToRoute(String route) {
    final index = _items.indexWhere((item) => item.route == route);
    if (index != -1) {
      setSelectedIndex(index);
    }
  }

  void next() {
    if (_selectedIndex < _items.length - 1) {
      setSelectedIndex(_selectedIndex + 1);
    }
  }

  void previous() {
    if (_selectedIndex > 0) {
      setSelectedIndex(_selectedIndex - 1);
    }
  }
}

// Widget that combines the bottom navigation bar with state management
class ManagedBottomNavigationBar extends StatelessWidget {
  final BottomNavigationController controller;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;
  final double? selectedFontSize;
  final double? unselectedFontSize;
  final Color? backgroundColor;
  final List<BoxShadow>? boxShadow;

  const ManagedBottomNavigationBar({
    super.key,
    required this.controller,
    this.selectedItemColor,
    this.unselectedItemColor,
    this.selectedFontSize,
    this.unselectedFontSize,
    this.backgroundColor,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return BottomNavigationBarWidget(
          selectedIndex: controller.selectedIndex,
          onTap: controller.setSelectedIndex,
          items: controller.items,
          selectedItemColor: selectedItemColor,
          unselectedItemColor: unselectedItemColor,
          selectedFontSize: selectedFontSize,
          unselectedFontSize: unselectedFontSize,
          backgroundColor: backgroundColor,
          boxShadow: boxShadow,
        );
      },
    );
  }
}

// Example usage widget showing different configurations
class BottomNavigationBarDemo extends StatefulWidget {
  const BottomNavigationBarDemo({super.key});

  @override
  State<BottomNavigationBarDemo> createState() =>
      _BottomNavigationBarDemoState();
}

class _BottomNavigationBarDemoState extends State<BottomNavigationBarDemo> {
  late BottomNavigationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = BottomNavigationController(
      items: AppNavigationItems.defaultItems,
      initialIndex: 0,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bottom Navigation Demo'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Selected Tab: ${_controller.selectedItem.label}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Index: ${_controller.selectedIndex}',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _controller.previous,
                  child: const Text('Previous'),
                ),
                ElevatedButton(
                  onPressed: _controller.next,
                  child: const Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: ManagedBottomNavigationBar(controller: _controller),
    );
  }
}
