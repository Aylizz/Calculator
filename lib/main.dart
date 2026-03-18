import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Neumorphism Calculator',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE6EEF8),
        fontFamily: 'Arial',
      ),
      home: const CalculatorScreen(),
    );
  }
}