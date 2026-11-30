import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

class ScrambleGame extends StatefulWidget {
  const ScrambleGame({super.key});

  @override
  State<ScrambleGame> createState() => _ScrambleGameState();
}

class _ScrambleGameState extends State<ScrambleGame> {
  final ctrl = TextEditingController();
  late String targetWord; // The correct translation
  late String englishWord; // The English hint
  late String scrambledWord;

  @override
  void initState() {
    super.initState();
    // Get the first word from the current unit
    final words = getWordsForUnit(AppData.currentUnit);
    final w = words[0];

    englishWord = w['en']!;
    targetWord = w[AppData.langCode] ?? w['es']!;

    // Scramble the letters
    var letters = targetWord.split('')..shuffle(Random());
    scrambledWord = letters.join();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Word Scramble")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Unscramble for '$englishWord' in ${AppData.selectedLang}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Scrambled Word Display
            Text(
              scrambledWord.toUpperCase(),
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                letterSpacing: 8,
                color: Color(0xFFFF4B4B),
              ),
            ),
            const SizedBox(height: 30),

            // Input Field
            TextField(
              controller: ctrl,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: "Type answer here",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
            const SizedBox(height: 20),

            // Check Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (ctrl.text.trim().toLowerCase() ==
                      targetWord.toLowerCase()) {
                    AppData.xp += 15;
                    AppData.unlockedLevel++;
                    showDialog(
                      context: context,
                      builder: (c) => AlertDialog(
                        title: const Text("Correct! 🎉"),
                        content: const Text("+15 XP and Unit Unlocked!"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(c),
                            child: const Text("Awesome"),
                          ),
                        ],
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Wrong! Try again."),
                        backgroundColor: Color.fromARGB(255, 81, 204, 161),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 55, 58, 229),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "CHECK",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
