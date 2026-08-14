import 'package:flutter/material.dart';

class LetterLearningCard extends StatelessWidget {
  const LetterLearningCard({
    super.key,
    required this.letter,
    required this.romanization,
    required this.meaning,
    required this.exampleWord,
    required this.onPlay,
  });

  final String letter;
  final String romanization;
  final String meaning;
  final String exampleWord;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple.shade50, Colors.indigo.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Hero(
            tag: 'letter-$letter',
            child: Text(
              letter,
              style: const TextStyle(fontSize: 96, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Text(romanization, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text(meaning, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.black54)),
          const SizedBox(height: 12),
          Text('Example word: $exampleWord', style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onPlay,
            icon: const Icon(Icons.volume_up),
            label: const Text('Hear sound'),
          ),
        ],
      ),
    );
  }
}
