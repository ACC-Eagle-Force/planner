# Custom Route Transitions Documentation

This document explains the custom route transition system implemented in the Wanex app.

## Overview

The custom route system provides smooth, animated transitions between screens with various animation types. It replaces the default MaterialPageRoute with custom transitions for a more polished user experience.

## Files Structure

```
lib/
├── utils/
│   └── custom_routes.dart          # Main custom routes implementation
├── screens/
│   ├── transition_demo.dart        # Demo screen for testing transitions
│   ├── splash.dart                 # Updated to use custom transitions
│   ├── onboarding.dart             # Updated to use custom transitions
│   ├── quick_setup.dart           # Updated to use custom transitions
│   └── home/
│       └── home.dart              # Updated to use custom transitions
└── main.dart                      # Updated to use route generator
```

## Available Transition Types

### 1. Slide Transitions

- **`TransitionType.slide`**: Slide from right to left (default)
- **`TransitionType.slideLeft`**: Slide from left to right
- **`TransitionType.slideUp`**: Slide from bottom to top

### 2. Fade Transitions

- **`TransitionType.fade`**: Simple fade in/out effect

### 3. Scale Transitions

- **`TransitionType.scale`**: Scale in/out effect

### 4. Rotation Transitions

- **`TransitionType.rotation`**: Rotate in/out effect

### 5. Combined Transitions

- **`TransitionType.slideFade`**: Combined slide and fade effect

### 6. Special Effects

- **`TransitionType.elastic`**: Elastic bounce effect
- **`TransitionType.bounce`**: Bounce effect

## Usage Examples

### Basic Navigation

```dart
// Navigate to a new screen with slide transition
AppNavigator.push(
  context,
  const NextScreen(),
  transitionType: TransitionType.slide,
);

// Navigate with custom duration
AppNavigator.push(
  context,
  const NextScreen(),
  transitionType: TransitionType.fade,
  duration: const Duration(milliseconds: 500),
);
```

### Replace Current Screen

```dart
// Replace current screen with elastic transition
AppNavigator.pushReplacement(
  context,
  const HomeScreen(),
  transitionType: TransitionType.elastic,
);
```

### Clear Navigation Stack

```dart
// Navigate and clear all previous screens
AppNavigator.pushAndRemoveUntil(
  context,
  const LoginScreen(),
  transitionType: TransitionType.scale,
);
```

## Route Generator

The `AppRouteGenerator` class handles named routes:

```dart
// In main.dart
MaterialApp(
  initialRoute: '/',
  onGenerateRoute: AppRouteGenerator.generateRoute,
)

// Available routes:
// '/' -> SplashScreen (fade transition)
// '/onboarding' -> OnboardingScreen (slide transition)
// '/quick-setup' -> QuickSetupScreen (slide up transition)
// '/home' -> MyHomePage (scale transition)
```

## Current App Flow

1. **Splash Screen** → **Onboarding** (fade transition)
2. **Onboarding** → **Quick Setup** (slide up transition)
3. **Quick Setup** → **Home** (elastic transition)
4. **Home** → **Transition Demo** (slide + fade transition)

## Customization

### Adding New Transition Types

1. Add new method to `CustomRouteTransitions` class:

```dart
static Route<T> customTransition<T extends Object?>(
  Widget page, {
  Duration duration = const Duration(milliseconds: 300),
  RouteSettings? settings,
}) {
  return PageRouteBuilder<T>(
    settings: settings,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // Your custom transition logic here
      return YourCustomTransition(
        animation: animation,
        child: child,
      );
    },
  );
}
```

2. Add to `TransitionType` enum:

```dart
enum TransitionType {
  // ... existing types
  custom,
}
```

3. Update `AppNavigator` methods to handle the new type.

### Modifying Existing Transitions

You can customize any existing transition by modifying the `CustomRouteTransitions` class methods. For example, to change the slide direction:

```dart
// Change slide direction
const begin = Offset(-1.0, 0.0); // Left to right instead of right to left
const end = Offset.zero;
```

## Performance Considerations

- **Duration**: Keep transition durations reasonable (200-600ms)
- **Curves**: Use appropriate curves for smooth animations
- **Memory**: Avoid complex animations on low-end devices
- **Testing**: Test transitions on different screen sizes and orientations

## Testing Transitions

Use the `TransitionDemoScreen` to test all available transitions:

1. Navigate to the home screen
2. Tap the animation icon in the header
3. Try different transition types
4. Observe the animations and timing

## Best Practices

1. **Consistency**: Use similar transitions for related screens
2. **Context**: Choose transitions that match the screen purpose
3. **Performance**: Avoid overly complex animations
4. **Accessibility**: Ensure transitions don't interfere with accessibility features
5. **Testing**: Test on various devices and screen sizes

## Troubleshooting

### Common Issues

1. **Import Conflicts**: Ensure proper imports and avoid duplicate class names
2. **Context Issues**: Make sure context is available in transition methods
3. **Performance**: Monitor animation performance on older devices
4. **Memory Leaks**: Properly dispose of animation controllers

### Debug Tips

1. Use `flutter inspector` to debug animation issues
2. Add `debugPrint` statements to track navigation flow
3. Test transitions in both directions (forward and back)
4. Verify proper cleanup of resources

## Future Enhancements

Potential improvements to the custom route system:

1. **Gesture-based transitions**: Swipe gestures for navigation
2. **Shared element transitions**: Animate shared elements between screens
3. **Dynamic transitions**: Transitions based on user preferences
4. **Performance monitoring**: Built-in performance tracking
5. **Accessibility**: Enhanced accessibility support for transitions
