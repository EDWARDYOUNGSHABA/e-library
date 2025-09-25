import 'package:flutter/material.dart';
import 'Welcome/welcome.dart'; // Your WelcomePage

void main() {
  runApp(const ELibraryApp());
}

class ELibraryApp extends StatelessWidget {
  const ELibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Library',
      theme: ThemeData(
        primaryColor: const Color(0xFF1E3C72),
        fontFamily: 'Roboto',
      ),
      home: const WelcomePage(), // Starts with WelcomePage
    );
  }
}
