import 'package:flutter/material.dart';
import 'package:assignment1_app/calculation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color.fromARGB(255, 68, 70, 231),
        ),
        brightness: Brightness.light,
      ),
      home: Calculation(title: 'GPA Calculator'),
    );
  }
}
