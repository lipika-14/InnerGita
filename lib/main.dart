import 'package:flutter/material.dart';
import 'screen/splash_screen.dart';

void main() {
  runApp(const InnerGitaApp());
}

class InnerGitaApp extends StatelessWidget {
  const InnerGitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}