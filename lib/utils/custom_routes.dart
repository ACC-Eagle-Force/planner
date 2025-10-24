import 'package:flutter/material.dart';
import 'package:planner/screens/home/home.dart';
import 'package:planner/screens/onboarding.dart';
import 'package:planner/screens/quick_setup.dart';
import 'package:planner/screens/splash.dart';

class CustomRouteTransitions {
  // Slide transition from right to left
  static Route<T> slideTransition<T extends Object?>(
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
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }

  // Slide transition from left to right
  static Route<T> slideTransitionLeft<T extends Object?>(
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
        const begin = Offset(-1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }

  // Slide transition from bottom to top
  static Route<T> slideTransitionUp<T extends Object?>(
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
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }

  // Fade transition
  static Route<T> fadeTransition<T extends Object?>(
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
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  // Scale transition
  static Route<T> scaleTransition<T extends Object?>(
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
        const curve = Curves.easeInOut;
        var tween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));

        return ScaleTransition(scale: animation.drive(tween), child: child);
      },
    );
  }

  // Rotation transition
  static Route<T> rotationTransition<T extends Object?>(
    Widget page, {
    Duration duration = const Duration(milliseconds: 500),
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const curve = Curves.easeInOut;
        var tween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));

        return RotationTransition(turns: animation.drive(tween), child: child);
      },
    );
  }

  // Combined slide and fade transition
  static Route<T> slideFadeTransition<T extends Object?>(
    Widget page, {
    Duration duration = const Duration(milliseconds: 400),
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;

        var slideTween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(slideTween),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    );
  }

  // Custom elastic transition
  static Route<T> elasticTransition<T extends Object?>(
    Widget page, {
    Duration duration = const Duration(milliseconds: 600),
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const curve = Curves.elasticOut;
        var tween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));

        return ScaleTransition(scale: animation.drive(tween), child: child);
      },
    );
  }

  // Custom bounce transition
  static Route<T> bounceTransition<T extends Object?>(
    Widget page, {
    Duration duration = const Duration(milliseconds: 500),
    RouteSettings? settings,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const curve = Curves.bounceOut;
        var tween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));

        return ScaleTransition(scale: animation.drive(tween), child: child);
      },
    );
  }
}

// Custom route generator for the app
class AppRouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return CustomRouteTransitions.fadeTransition(
          const SplashScreen(),
          settings: settings,
        );
      case '/onboarding':
        return CustomRouteTransitions.slideTransition(
          const OnboardingScreen(),
          settings: settings,
        );
      case '/quick-setup':
        return CustomRouteTransitions.slideTransitionUp(
          const QuickSetupScreen(),
          settings: settings,
        );
      case '/home':
        return CustomRouteTransitions.scaleTransition(
          const MyHomePage(title: 'Wanex Home'),
          settings: settings,
        );
      default:
        return CustomRouteTransitions.fadeTransition(
          const NotFoundScreen(),
          settings: settings,
        );
    }
  }
}

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Not Found'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          '404 - Page Not Found',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// Custom route generator for the app

// Navigation helper class
class AppNavigator {
  // Navigate with custom transitions
  static Future<T?> push<T extends Object?>(
    BuildContext context,
    Widget page, {
    TransitionType transitionType = TransitionType.slide,
    Duration? duration,
  }) {
    Route<T> route;

    switch (transitionType) {
      case TransitionType.slide:
        route = CustomRouteTransitions.slideTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.slideLeft:
        route = CustomRouteTransitions.slideTransitionLeft<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.slideUp:
        route = CustomRouteTransitions.slideTransitionUp<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.fade:
        route = CustomRouteTransitions.fadeTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.scale:
        route = CustomRouteTransitions.scaleTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.rotation:
        route = CustomRouteTransitions.rotationTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 500),
        );
        break;
      case TransitionType.slideFade:
        route = CustomRouteTransitions.slideFadeTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 400),
        );
        break;
      case TransitionType.elastic:
        route = CustomRouteTransitions.elasticTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 600),
        );
        break;
      case TransitionType.bounce:
        route = CustomRouteTransitions.bounceTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 500),
        );
        break;
    }

    return Navigator.of(context).push<T>(route);
  }

  // Replace current route with custom transition
  static Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    BuildContext context,
    Widget page, {
    TransitionType transitionType = TransitionType.slide,
    Duration? duration,
  }) {
    Route<T> route;

    switch (transitionType) {
      case TransitionType.slide:
        route = CustomRouteTransitions.slideTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.slideLeft:
        route = CustomRouteTransitions.slideTransitionLeft<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.slideUp:
        route = CustomRouteTransitions.slideTransitionUp<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.fade:
        route = CustomRouteTransitions.fadeTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.scale:
        route = CustomRouteTransitions.scaleTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.rotation:
        route = CustomRouteTransitions.rotationTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 500),
        );
        break;
      case TransitionType.slideFade:
        route = CustomRouteTransitions.slideFadeTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 400),
        );
        break;
      case TransitionType.elastic:
        route = CustomRouteTransitions.elasticTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 600),
        );
        break;
      case TransitionType.bounce:
        route = CustomRouteTransitions.bounceTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 500),
        );
        break;
    }

    return Navigator.of(context).pushReplacement<T, TO>(route);
  }

  // Navigate and clear stack
  static Future<T?> pushAndRemoveUntil<T extends Object?>(
    BuildContext context,
    Widget page, {
    TransitionType transitionType = TransitionType.slide,
    Duration? duration,
  }) {
    Route<T> route;

    switch (transitionType) {
      case TransitionType.slide:
        route = CustomRouteTransitions.slideTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.slideLeft:
        route = CustomRouteTransitions.slideTransitionLeft<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.slideUp:
        route = CustomRouteTransitions.slideTransitionUp<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.fade:
        route = CustomRouteTransitions.fadeTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.scale:
        route = CustomRouteTransitions.scaleTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 300),
        );
        break;
      case TransitionType.rotation:
        route = CustomRouteTransitions.rotationTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 500),
        );
        break;
      case TransitionType.slideFade:
        route = CustomRouteTransitions.slideFadeTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 400),
        );
        break;
      case TransitionType.elastic:
        route = CustomRouteTransitions.elasticTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 600),
        );
        break;
      case TransitionType.bounce:
        route = CustomRouteTransitions.bounceTransition<T>(
          page,
          duration: duration ?? const Duration(milliseconds: 500),
        );
        break;
    }

    return Navigator.of(context).pushAndRemoveUntil<T>(route, (route) => false);
  }
}

// Enum for transition types
enum TransitionType {
  slide,
  slideLeft,
  slideUp,
  fade,
  scale,
  rotation,
  slideFade,
  elastic,
  bounce,
}
