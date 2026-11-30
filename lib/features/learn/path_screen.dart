import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import 'quiz_screen.dart';

// Changed to StatefulWidget so the screen updates when you switch languages!
class PathScreen extends StatefulWidget {
  const PathScreen({super.key});

  @override
  State<PathScreen> createState() => _PathScreenState();
}

class _PathScreenState extends State<PathScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "${languages.firstWhere((l) => l['name'] == AppData.selectedLang)['flag']} ${AppData.selectedLang} - 12 Units",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF58CC02),
            fontSize: 16,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(child: Text("❤️ ${AppData.hearts} ⭐ ${AppData.xp}")),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: languages.length,
                itemBuilder: (c, i) => GestureDetector(
                  onTap: () {
                    // THIS IS THE FIX: It updates the language and rebuilds the screen
                    setState(() {
                      AppData.selectedLang = languages[i]['name']!;
                      AppData.langCode = languages[i]['code']!;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: languages[i]['name'] == AppData.selectedLang
                          ? const Color(0xFF58CC02)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      "${languages[i]['flag']} ${languages[i]['name']}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: languages[i]['name'] == AppData.selectedLang
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "A to Z Path - From Alphabet to Fluency!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 20),
            ...List.generate(curriculum.length, (i) {
              final unit = curriculum[i]!;
              final locked = i > AppData.unlockedLevel;

              return Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (locked) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Locked! Complete previous units"),
                          ),
                        );
                        return;
                      }
                      AppData.currentUnit = i;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuizScreen(unitIndex: i),
                        ),
                      );
                    },
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: locked
                            ? Colors.grey.shade400
                            : unit['color'] as Color,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        locked ? Icons.lock : unit['icon'] as IconData,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Unit ${i + 1}: ${unit['title']}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    unit['subtitle'],
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                  const SizedBox(height: 24),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
