import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const Week2ProfileApp());
}

class Week2ProfileApp extends StatelessWidget {
  const Week2ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 2 Profile',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const HomeScreen(),
    );
  }
}
