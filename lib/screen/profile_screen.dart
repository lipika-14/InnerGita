import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F0),
        title: const Text("Profile 👤"),
      ),

      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            ListTile(
              leading: Icon(Icons.notifications),
              title: Text("Daily Notifications"),
            ),

            ListTile(
              leading: Icon(Icons.dark_mode),
              title: Text("Dark Mode"),
            ),

            ListTile(
              leading: Icon(Icons.info),
              title: Text("About InnerGita"),
            ),

          ],
        ),
      ),
    );
  }
}