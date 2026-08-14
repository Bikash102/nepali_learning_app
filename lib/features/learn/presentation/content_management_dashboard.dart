import 'package:flutter/material.dart';
import '../application/content_management_service.dart';
import '../domain/cms_content_models.dart';

class ContentManagementDashboard extends StatelessWidget {
  const ContentManagementDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final service = ContentManagementService();
    final letters = <LetterContent>[
      const LetterContent(id: 'letter-a', character: 'अ', romanization: 'a', audio: 'audio/a.mp3', exampleWord: 'अनार', image: 'images/a.png', difficulty: 'beginner'),
    ];
    final words = <WordContent>[
      const WordContent(id: 'word-1', nepaliWord: 'आमा', romanization: 'aamaa', englishMeaning: 'mother', image: 'images/amma.png', audio: 'audio/amma.mp3', category: 'family'),
    ];
    final lessons = <LessonContentDraft>[
      const LessonContentDraft(id: 'lesson-1', title: 'Welcome lesson', level: 'beginner', activities: ['listen', 'speak'], rewards: ['10 XP'], prerequisites: [], status: 'draft', version: '1.0.0'),
    ];
    final stories = <StoryContent>[
      const StoryContent(id: 'story-1', title: 'Family story', text: 'A happy family learns together.', audio: 'audio/story.mp3', characters: ['Mother', 'Child'], vocabulary: ['आमा']),
    ];
    final culture = <CultureContent>[
      const CultureContent(id: 'culture-1', category: 'festival', description: 'Dashain celebration', images: ['images/dashain.png'], audio: 'audio/dashain.mp3'),
    ];

    final issues = service.validateContent(letters: letters, words: words, lessons: lessons, stories: stories, culture: culture);
    final state = service.publishDraft(version: '1.0.1', releaseDate: DateTime(2026, 8, 2));

    return Scaffold(
      appBar: AppBar(title: const Text('Content Management')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionCard(
                title: 'Content workflow',
                children: [
                  Text('Status: ${state.status}'),
                  Text('Version: ${state.version}'),
                  Text('Release date: ${state.releaseDate.toLocal().toString().split(' ').first}'),
                ],
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Validation results',
                children: issues.isEmpty
                    ? const [Text('All content passed validation.')]
                    : issues.map((issue) => Text('• ${issue.code}: ${issue.message}')).toList(),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Authoring targets',
                children: const [
                  Text('• New letters'),
                  Text('• New words'),
                  Text('• New lessons'),
                  Text('• New quizzes'),
                  Text('• New stories'),
                  Text('• New culture lessons'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }
}
