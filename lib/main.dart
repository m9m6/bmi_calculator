import 'package:bmi_calculator/screens/calculator_screen.dart';
import 'package:bmi_calculator/screens/result_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: CalculatorScreen.routeName,
      routes: {
        CalculatorScreen.routeName: (context) => const CalculatorScreen(),
        ResultScreen.routeName: (context) => const ResultScreen(),
      },
    );
  }
}
