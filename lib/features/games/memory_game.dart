import 'dart:math';

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

class MemoryGame extends StatefulWidget {
  const MemoryGame({super.key});

  @override
  State<MemoryGame> createState() => _MemoryGameState();
}

class _MemoryGameState extends State<MemoryGame> {
  late List<Map<String, String>> cards;
  int? firstSelectedIndex;
  Set<int> matchedIndices = {};

  @override
  void initState() {
    super.initState();
    // Get 3 words for 3 pairs (6 cards total)
    final words = getWordsForUnit(AppData.currentUnit).take(3).toList();

    cards = [];
    for (var w in words) {
      final en = w['en']!;
      final tr = w[AppData.langCode] ?? w['es']!;

      // Add English card
      cards.add({'text': en, 'pairId': en});
      // Add Translation card
      cards.add({'text': tr, 'pairId': en});
    }
    // Shuffle the cards randomly
    cards.shuffle(Random());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Memory Match")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 columns
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: cards.length,
          itemBuilder: (context, index) {
            // A card is face up if it's the first selected OR it's already matched
            final isFaceUp =
                firstSelectedIndex == index || matchedIndices.contains(index);

            return GestureDetector(
              onTap: () {
                // Ignore if face up or already matched
                if (isFaceUp) return;

                if (firstSelectedIndex == null) {
                  // First card flipped
                  setState(() => firstSelectedIndex = index);
                } else {
                  // Second card flipped
                  final firstCard = cards[firstSelectedIndex!];
                  final secondCard = cards[index];

                  if (firstCard['pairId'] == secondCard['pairId']) {
                    // MATCH!
                    setState(() {
                      matchedIndices.add(firstSelectedIndex!);
                      matchedIndices.add(index);
                      AppData.xp += 5;
                      firstSelectedIndex = null;
                    });

                    if (matchedIndices.length == cards.length) {
                      AppData.unlockedLevel++;
                      showDialog(
                        context: context,
                        builder: (c) => AlertDialog(
                          title: const Text("All Matched! 🎉"),
                          content: const Text("+25 XP and Unit Unlocked!"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(c),
                              child: const Text("Awesome"),
                            ),
                          ],
                        ),
                      );
                    }
                  } else {
                    // NO MATCH - Flip them back after a short delay
                    setState(
                      () => firstSelectedIndex = index,
                    ); // briefly show the wrong card
                    Future.delayed(const Duration(milliseconds: 800), () {
                      if (mounted) {
                        setState(() => firstSelectedIndex = null);
                      }
                    });
                  }
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isFaceUp
                      ? const Color(0xFFCE82FF)
                      : const Color(0xFF1CB0F6), // Purple if up, Blue if down
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    if (!isFaceUp)
                      const BoxShadow(
                        color: Colors.black26,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                  ],
                ),
                child: Center(
                  child: Text(
                    isFaceUp ? cards[index]['text']! : "?",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
