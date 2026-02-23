import 'package:flutter/material.dart';
import 'package:planner/services/user_session_manager.dart';
import 'package:planner/utils/custom_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sessionManager = await UserSessionManager.getInstance();
  final sessionSummary = await sessionManager.getSessionSummary();

  // Decide initial route based on session status
  String initialRoute = '/';
  if (sessionSummary.hasCompletedInitialSetup) {
    initialRoute = '/home';
  }

  runApp(MyApp(initialRoute: initialRoute));
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wanex',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: initialRoute,
      onGenerateRoute: AppRouteGenerator.generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
