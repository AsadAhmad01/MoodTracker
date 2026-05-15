import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/mood_store.dart';
import 'widgets/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MoodStore(),
      child: const MoodTrackerApp(),
    ),
  );
}

class MoodTrackerApp extends StatelessWidget {
  const MoodTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF9B8EC4),
        fontFamily: 'Nunito',
      ),
      home: const HomeScreen(),
    );
  }
}
