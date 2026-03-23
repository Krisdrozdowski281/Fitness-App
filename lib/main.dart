import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'features/timer/timer_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive for local data persistence
  await Hive.initFlutter();
  
  runApp(
    // ProviderScope enables Riverpod for the entire app
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HIIT App',
      theme: AppTheme.darkTheme,
      home: const TimerScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
