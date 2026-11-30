import 'package:flutter/material.dart';

import 'word_connect_game.dart';
import 'memory_game.dart'; // Make sure this is imported!
import 'scramble_game.dart';

class GamesHub extends StatelessWidget {
  const GamesHub({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Games Hub")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          gameTile(
            context,
            "Word Connect",
            "Match English to Translation",
            Icons.link,
            const Color(0xFF1CB0F6),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WordConnectGame()),
            ),
          ),
          gameTile(
            context,
            "Sentence Builder",
            "Put the words in order",
            Icons.construction,
            const Color(0xFFFFC800),
          ),
          gameTile(
            context,
            "Memory Match",
            "Find the pairs",
            Icons.style,
            const Color(0xFFCE82FF),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MemoryGame()),
            ), // <-- FIXED HERE
          ),
          gameTile(
            context,
            "Word Scramble",
            "Unscramble the letters",
            Icons.shuffle,
            const Color.fromARGB(255, 88, 73, 252),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ScrambleGame()),
            ),
          ),
        ],
      ),
    );
  }

  Widget gameTile(
    BuildContext c,
    String title,
    String sub,
    IconData icon,
    Color color, {
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(sub),
        onTap:
            onTap ??
            () {
              ScaffoldMessenger.of(
                c,
              ).showSnackBar(SnackBar(content: Text("$title is coming next!")));
            },
      ),
    );
  }
}
