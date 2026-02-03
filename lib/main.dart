import 'package:flutter/material.dart';
import 'screens/home_screen.dart';


void main() {
  runApp(const KidLearningApp());
}

class KidLearningApp extends StatelessWidget {
  const KidLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kid Learning',
      theme: ThemeData(
        primaryColor: Colors.blueAccent,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        fontFamily: 'Poppins',
      ),
      home: const HomeScreen(),
    );
  }
}
