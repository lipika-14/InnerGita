import 'package:flutter/material.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F0),
        title: const Text("Saved Shlokas ❤️"),
      ),

      body: const Center(
        child: Text(
          "No saved shlokas yet",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}