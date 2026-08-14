import 'package:flutter/material.dart';
import '../models/vocabulary_word.dart';
import '../services/sentence_repository.dart';

class WordDetailScreen extends StatelessWidget {
  const WordDetailScreen({super.key, required this.word});

  final VocabularyWord word;

  @override
  Widget build(BuildContext context) {
    final sentences = SentenceRepository().getExampleSentences(word.id);
    return Scaffold(
      appBar: AppBar(title: Text(word.spelling)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(word.spelling, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(word.romanization, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(word.englishMeaning, style: const TextStyle(fontSize: 18, color: Colors.black54)),
              const SizedBox(height: 16),
              Text('Category: ${word.category}', style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text('Difficulty: ${word.difficulty}', style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              const Text('Example sentences', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...sentences.map((sentence) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text('• $sentence'),
              )),
              const SizedBox(height: 16),
              const Text('Related words', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: word.relatedWords.map((item) => Chip(label: Text(item))).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
