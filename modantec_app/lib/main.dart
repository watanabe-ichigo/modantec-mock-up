
import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const ModantecApp());
}

class ModantecApp extends StatelessWidget {
  const ModantecApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'myガレージ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF172C48),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
