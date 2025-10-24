# Bottom Navigation Bar Widget Documentation

This document explains the reusable bottom navigation bar widget system implemented in the Wanex app.

## Overview

The `BottomNavigationBarWidget` is a customizable, reusable component that provides consistent bottom navigation across the app. It includes state management, multiple predefined configurations, and extensive customization options.

## Files Structure

```
lib/
├── widgets/
│   └── bottom_navigation_bar_widget.dart    # Main widget implementation
├── screens/
│   ├── bottom_navigation_demo.dart          # Demo screen for testing
│   └── home/
│       └── home.dart                        # Updated to use the widget
```

## Core Components

### 1. BottomNavigationBarWidget

The main widget that renders the bottom navigation bar with customizable styling.

### 2. BottomNavigationItem

Data class representing a navigation item with icon, label, and optional route.

### 3. BottomNavigationController

State management class that handles navigation state and provides methods for programmatic navigation.

### 4. ManagedBottomNavigationBar

A wrapper widget that combines the navigation bar with automatic state management.

## Usage Examples

### Basic Usage

```dart
// Simple usage with default items
BottomNavigationBarWidget(
  selectedIndex: 0,
  onTap: (index) => setState(() => _selectedIndex = index),
  items: AppNavigationItems.defaultItems,
)
```

### With State Management

```dart
class MyScreen extends StatefulWidget {
  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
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
      body: Center(child: Text('Selected: ${_controller.selectedItem.label}')),
      bottomNavigationBar: ManagedBottomNavigationBar(
        controller: _controller,
      ),
    );
  }
}
```

### Custom Styling

```dart
BottomNavigationBarWidget(
  selectedIndex: _selectedIndex,
  onTap: _onTap,
  items: _items,
  selectedItemColor: Colors.purple,
  unselectedItemColor: Colors.grey,
  backgroundColor: Colors.white,
  selectedFontSize: 14,
  unselectedFontSize: 12,
  boxShadow: [
    BoxShadow(
      color: Colors.black.withOpacity(0.2),
      blurRadius: 15,
      offset: const Offset(0, -5),
    ),
  ],
)
```

## Predefined Navigation Items

### Default Items

```dart
AppNavigationItems.defaultItems
// Home, Tasks, Stats, Settings
```

### Planner Items

```dart
AppNavigationItems.plannerItems
// Home, Tasks, Calendar, Analytics, Profile
```

### Minimal Items

```dart
AppNavigationItems.minimalItems
// Home, Add, Profile
```

## Custom Navigation Items

```dart
final customItems = [
  BottomNavigationItem(
    icon: Icons.home_outlined,
    activeIcon: Icons.home,
    label: 'Home',
    route: '/home',
  ),
  BottomNavigationItem(
    icon: Icons.shopping_cart_outlined,
    activeIcon: Icons.shopping_cart,
    label: 'Shop',
    route: '/shop',
  ),
  BottomNavigationItem(
    icon: Icons.person_outline,
    activeIcon: Icons.person,
    label: 'Profile',
    route: '/profile',
  ),
];
```

## Controller Methods

### Navigation

```dart
// Set selected index
controller.setSelectedIndex(2);

// Navigate to specific route
controller.navigateToRoute('/tasks');

// Navigate programmatically
controller.next();        // Go to next tab
controller.previous();    // Go to previous tab
```

### State Access

```dart
// Get current selection
int currentIndex = controller.selectedIndex;
BottomNavigationItem currentItem = controller.selectedItem;
List<BottomNavigationItem> allItems = controller.items;
```

## Customization Options

### Colors

- `selectedItemColor`: Color for selected tab
- `unselectedItemColor`: Color for unselected tabs
- `backgroundColor`: Background color of the navigation bar

### Typography

- `selectedFontSize`: Font size for selected tab label
- `unselectedFontSize`: Font size for unselected tab labels

### Visual Effects

- `boxShadow`: Custom shadow effects
- Custom icons for active/inactive states

## Advanced Features

### Programmatic Navigation

```dart
// Navigate based on business logic
if (user.hasNewTasks) {
  controller.navigateToRoute('/tasks');
} else {
  controller.setSelectedIndex(0);
}
```

### Dynamic Items

```dart
// Update items based on user state
void updateNavigationItems() {
  final items = user.isAdmin 
    ? AppNavigationItems.adminItems
    : AppNavigationItems.userItems;
  
  _controller = BottomNavigationController(
    items: items,
    initialIndex: _controller.selectedIndex,
  );
}
```

### Route Integration

```dart
// Integrate with app routing
controller.navigateToRoute('/settings');
// This will update the navigation state and can trigger route changes
```

## Best Practices

### 1. State Management

- Always dispose of the controller in `dispose()` method
- Use `ManagedBottomNavigationBar` for automatic state management
- Initialize controller in `initState()`

### 2. Performance

- Avoid recreating items list unnecessarily
- Use `const` constructors where possible
- Dispose controllers properly to prevent memory leaks

### 3. Accessibility

- Provide meaningful labels for screen readers
- Ensure sufficient color contrast
- Test with accessibility tools

### 4. User Experience

- Keep navigation items to 3-5 tabs maximum
- Use consistent icons and labels
- Provide visual feedback for current selection

## Testing

### Demo Screen

Use `BottomNavigationDemoScreen` to test all features:

1. Navigate to home screen
2. Tap the navigation icon in the header
3. Test different navigation configurations
4. Try programmatic navigation methods

### Unit Testing

```dart
test('BottomNavigationController should update selected index', () {
  final controller = BottomNavigationController();
  controller.setSelectedIndex(2);
  expect(controller.selectedIndex, 2);
  expect(controller.selectedItem.label, 'Stats');
});
```

## Troubleshooting

### Common Issues

1. **Controller Not Disposed**

   ```dart
   // Always dispose in StatefulWidget
   @override
   void dispose() {
     _controller.dispose();
     super.dispose();
   }
   ```

2. **Items Not Updating**

   ```dart
   // Recreate controller with new items
   _controller = BottomNavigationController(
     items: newItems,
     initialIndex: _controller.selectedIndex,
   );
   ```

3. **State Not Persisting**

   ```dart
   // Use AnimatedBuilder to listen to controller changes
   AnimatedBuilder(
     animation: _controller,
     builder: (context, child) {
       return Text('Selected: ${_controller.selectedItem.label}');
     },
   )
   ```

### Debug Tips

1. Use `debugPrint` to track navigation state changes
2. Check controller initialization in `initState()`
3. Verify proper disposal in `dispose()`
4. Test with different screen sizes and orientations

## Future Enhancements

Potential improvements to the bottom navigation system:

1. **Badge Support**: Add notification badges to tabs
2. **Animation**: Custom transition animations between tabs
3. **Persistence**: Save navigation state across app restarts
4. **Theming**: Integration with app theme system
5. **Accessibility**: Enhanced accessibility features
6. **Analytics**: Built-in navigation analytics tracking

## Integration with App Architecture

The bottom navigation widget integrates seamlessly with:

- **Custom Routes**: Navigation state can trigger route changes
- **State Management**: Works with Provider, Bloc, or other state solutions
- **Theming**: Respects app theme colors and styles
- **Responsive Design**: Adapts to different screen sizes
