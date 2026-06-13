import 'package:flutter/material.dart';
import 'verse_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> emotions = const [
    {"emoji": "😰", "title": "Anxiety"},
    {"emoji": "😞", "title": "Stress"},
    {"emoji": "🧠", "title": "Overthinking"},
    {"emoji": "😔", "title": "Sadness"},
    {"emoji": "😡", "title": "Anger"},
    {"emoji": "🌱", "title": "Motivation"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F0),
        elevation: 0,
        title: const Text(
          "Welcome to InnerGita 🌿",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "How are you feeling today?",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: emotions.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),

                itemBuilder: (context, index) {

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VerseScreen(
                            emotion: emotions[index]["title"]!,
                          ),
                        ),
                      );
                    },

                    child: Card(
                      color: Colors.white,
                      elevation: 3,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Text(
                              emotions[index]["emoji"]!,
                              style: const TextStyle(fontSize: 35),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              emotions[index]["title"]!,
                              style: const TextStyle(
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}