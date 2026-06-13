import 'package:flutter/material.dart';

class VerseScreen extends StatelessWidget {
  final String emotion;

  const VerseScreen({
    super.key,
    required this.emotion,
  });

  Map<String, Map<String, String>> getShloka() {
    return {
      "Anxiety": {
        "sanskrit": "कर्मण्येवाधिकारस्ते मा फलेषु कदाचन।",
        "translation":
            "You have the right to perform your actions, but not over the results.",
        "reflection":
            "Focus on your effort instead of worrying about outcomes."
      },

      "Stress": {
        "sanskrit": "उद्धरेदात्मनाऽत्मानं नात्मानमवसादयेत्।",
        "translation":
            "Lift yourself by yourself; do not degrade yourself.",
        "reflection":
            "You are your greatest support system."
      },

      "Overthinking": {
        "sanskrit": "सर्वधर्मान्परित्यज्य मामेकं शरणं व्रज।",
        "translation":
            "Abandon all worries and surrender unto Me.",
        "reflection":
            "Not everything needs to be controlled by you."
      },

      "Sadness": {
        "sanskrit": "देहिनोऽस्मिन्यथा देहे कौमारं यौवनं जरा।",
        "translation":
            "Just as the body changes from childhood to old age, change is natural.",
        "reflection":
            "This difficult phase will also pass."
      },

      "Anger": {
        "sanskrit": "क्रोधाद्भवति सम्मोहः सम्मोहात्स्मृतिविभ्रमः।",
        "translation":
            "From anger comes confusion and loss of wisdom.",
        "reflection":
            "Pause before reacting."
      },

      "Motivation": {
        "sanskrit": "नियतं कुरु कर्म त्वं कर्म ज्यायो ह्यकर्मणः।",
        "translation":
            "Perform your duties, for action is superior to inaction.",
        "reflection":
            "Progress begins with action."
      },
    };
  }

  @override
  Widget build(BuildContext context) {
    final shloka = getShloka()[emotion]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5F0),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F5F0),
        title: Text(emotion),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(Icons.favorite_border),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Sanskrit Shloka",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              shloka["sanskrit"]!,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "English Translation",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              shloka["translation"]!,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            const Text(
              "Life Reflection",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              shloka["reflection"]!,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}