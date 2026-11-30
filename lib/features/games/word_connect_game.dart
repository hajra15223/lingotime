import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';

class WordConnectGame extends StatefulWidget {
  const WordConnectGame({super.key});

  @override
  State<WordConnectGame> createState() => _WordConnectGameState();
}

class _WordConnectGameState extends State<WordConnectGame> {
  String? selectedEn;
  Set<String> matched = {};
  int score = 0;

  late List<String> enWords;
  late List<String> trWords;

  @override
  void initState() {
    super.initState();
    // Get 4 words from the current unit
    final allUnitWords = getWordsForUnit(AppData.currentUnit);
    enWords = allUnitWords.map((e) => e['en']!).take(4).toList();
    trWords = enWords.map((e) => getLocal(e)).toList()..shuffle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Word Connect - Score: $score")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Left Column (English)
            Expanded(
              child: Column(
                children: enWords.map((word) {
                  final isMatched = matched.contains(word);
                  final isSelected = selectedEn == word;

                  return GestureDetector(
                    onTap: () {
                      if (!isMatched) setState(() => selectedEn = word);
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isMatched
                            ? Colors.green.shade100
                            : isSelected
                            ? Colors.blue.shade100
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Center(
                        child: Text(
                          word,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(width: 16),

            // Right Column (Translation)
            Expanded(
              child: Column(
                children: trWords.map((translation) {
                  // Find which English word this translation belongs to
                  String? matchEn;
                  for (var e in enWords) {
                    if (getLocal(e) == translation) matchEn = e;
                  }
                  final isMatched =
                      matchEn != null && matched.contains(matchEn);

                  return GestureDetector(
                    onTap: () {
                      if (selectedEn == null || isMatched) return;

                      if (getLocal(selectedEn!) == translation) {
                        // Correct Match!
                        setState(() {
                          matched.add(selectedEn!);
                          score += 10;
                          AppData.xp += 10;
                          selectedEn = null;
                        });

                        // Check for win
                        if (matched.length == enWords.length) {
                          AppData.unlockedLevel++;
                          showDialog(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: const Text("You Win! 🎉"),
                              content: const Text("+40 XP and Unit Unlocked!"),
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
                        // Wrong Match
                        setState(() => selectedEn = null);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Wrong! Try again."),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isMatched ? Colors.green.shade100 : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Center(
                        child: Text(
                          translation,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
