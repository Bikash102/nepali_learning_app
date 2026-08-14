import 'package:flutter/material.dart';
import '../application/content_template.dart';

class ContentAuthoringPreview extends StatelessWidget {
  const ContentAuthoringPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final template = LessonTemplate(
      id: 'new-lesson',
      title: 'New lesson',
      nepaliText: 'नयाँ',
      romanization: 'naya',
      englishMeaning: 'New lesson',
      audio: 'audio/new.mp3',
      illustration: 'images/new.png',
      difficulty: 'beginner',
      estimatedDuration: 6,
      xpReward: 12,
      prerequisites: const [],
      tags: const ['starter'],
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Content Authoring Preview')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Authoring template', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(template.toJson().toString()),
          ],
        ),
      ),
    );
  }
}
