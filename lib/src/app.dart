import 'package:flutter/material.dart';
import 'screens/sdui_screen.dart';
import 'navigation/navigation_service.dart';

// FIX: Converted to a StatelessWidget as it holds no state itself.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Assign the global key to the navigator
      navigatorKey: navigatorKey,
      title: 'ReactiveDash',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.cyan,
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
        cardColor: const Color(0xFF16213E),
      ),
      // The initial route is the dashboard screen, loaded by our generic SduiScreen
      home: const SduiScreen(screenId: 'welcome'),
    );
  }
}