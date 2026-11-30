import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/services/tts_service.dart';

class QuizScreen extends StatefulWidget {
  final int unitIndex;
  const QuizScreen({super.key, required this.unitIndex});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int qIndex = 0;
  String? ans;

  @override
  Widget build(BuildContext context) {
    final words = getWordsForUnit(widget.unitIndex);

    // If finished all questions in the unit
    if (qIndex >= words.length) {
      return Scaffold(
        appBar: AppBar(title: const Text("Unit Complete!")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "🎉 Unit Complete!",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "You learned ${words.length} words!",
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (AppData.unlockedLevel == widget.unitIndex)
                    AppData.unlockedLevel++;
                  AppData.xp += 50;
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF58CC02),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 14,
                  ),
                ),
                child: const Text(
                  "Unlock Next +50 XP",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final w = words[qIndex];
    final correct = w[AppData.langCode] ?? w['es']!;
    final opts = [correct, getLocal('Thank You'), getLocal('Water')]..shuffle();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Unit ${widget.unitIndex + 1}: Quiz - ${qIndex + 1}/${words.length}",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: (qIndex + 1) / words.length,
              color: const Color(0xFF58CC02),
            ),
            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: Text(
                    "How do you say '${w['en']}' in ${AppData.selectedLang}?",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.volume_up,
                    color: Color(0xFF1CB0F6),
                    size: 30,
                  ),
                  onPressed: () => TtsService.speak(
                    w['en']!,
                    'en',
                  ), // Speaks the English word
                ),
              ],
            ),
            const SizedBox(height: 30),

            ...opts
                .map(
                  (o) => GestureDetector(
                    onTap: () {
                      if (ans != null) return; // Prevent multiple taps
                      setState(() => ans = o);

                      if (o == correct) {
                        AppData.xp += 10;
                        Future.delayed(const Duration(milliseconds: 800), () {
                          if (mounted) {
                            setState(() {
                              qIndex++;
                              ans = null;
                            });
                          }
                        });
                      } else {
                        // If wrong, show the correct answer after a delay
                        Future.delayed(const Duration(milliseconds: 1500), () {
                          if (mounted) {
                            setState(() {
                              qIndex++;
                              ans = null;
                            });
                          }
                        });
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: ans == o
                            ? (o == correct
                                  ? Colors.green.shade100
                                  : Colors.red.shade100)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Text(
                        o,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }
}
