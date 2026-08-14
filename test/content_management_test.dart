import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/content_management_service.dart';
import 'package:nepali_learning_app/features/learn/domain/cms_content_models.dart';

void main() {
  group('ContentManagementService', () {
    test('validation flags missing audio and images', () {
      final service = ContentManagementService();
      final issues = service.validateContent(
        letters: const [LetterContent(id: 'a', character: 'अ', romanization: 'a', audio: '', exampleWord: 'अमृत', image: '', difficulty: 'beginner')],
        words: const [WordContent(id: 'w1', nepaliWord: 'आमा', romanization: 'aamaa', englishMeaning: 'mother', image: '', audio: '', category: 'family')],
        lessons: const [LessonContentDraft(id: 'l1', title: 'Welcome', level: 'beginner', activities: ['listen'], rewards: ['10 XP'], prerequisites: [], status: 'draft', version: '1.0.0')],
        stories: const [StoryContent(id: 's1', title: 'Story', text: 'Hello', audio: '', characters: ['Child'], vocabulary: ['आमा'])],
        culture: const [CultureContent(id: 'c1', category: 'festival', description: 'Dashain', images: [], audio: '')],
      );

      expect(issues, isNotEmpty);
      expect(issues.any((issue) => issue.code == 'missing_audio'), isTrue);
      expect(issues.any((issue) => issue.code == 'missing_image'), isTrue);
    });

    test('publishing a draft returns a published workflow state', () {
      final service = ContentManagementService();
      final state = service.publishDraft(version: '1.0.2', releaseDate: DateTime(2026, 8, 2));

      expect(state.status, 'published');
      expect(state.version, '1.0.2');
      expect(state.releaseDate, isNotNull);
    });

    test('validation catches duplicate IDs, broken references, invalid romanization, missing translations, and empty objectives', () {
      final service = ContentManagementService();
      final issues = service.validateContent(
        letters: const [
          LetterContent(id: 'dup', character: 'अ', romanization: 'a', audio: 'audio/a.mp3', exampleWord: 'अमृत', image: 'images/a.png', difficulty: 'beginner'),
        ],
        words: const [
          WordContent(id: 'dup', nepaliWord: 'आमा', romanization: 'aamaa', englishMeaning: 'mother', image: 'images/amma.png', audio: 'audio/amma.mp3', category: 'family'),
        ],
        lessons: const [
          LessonContentDraft(
            id: 'lesson-1',
            title: 'Welcome',
            level: 'beginner',
            activities: ['listen'],
            rewards: ['10 XP'],
            prerequisites: ['missing-prereq'],
            status: 'draft',
            version: '1.0.0',
            objectives: [],
            vocabulary: ['आमा'],
            romanization: 'नमस्ते',
            englishMeaning: '',
            images: ['images/lesson.png'],
            audio: ['audio/lesson.mp3'],
            tracingActivity: true,
            speakingPractice: true,
            flashCards: true,
            miniGame: true,
            quiz: true,
            reviewActivity: true,
            reward: '10 XP',
            quizReference: 'missing-quiz',
            translations: {'en': ''},
          ),
        ],
        stories: const [StoryContent(id: 's1', title: 'Story', text: 'Hello', audio: 'audio/story.mp3', characters: ['Child'], vocabulary: ['आमा'])],
        culture: const [CultureContent(id: 'c1', category: 'festival', description: 'Dashain', images: ['images/festival.png'], audio: 'audio/festival.mp3')],
      );

      expect(issues.map((issue) => issue.code), containsAll(<String>['duplicate_id', 'broken_prerequisite_reference', 'broken_quiz_reference', 'invalid_roman_transliteration', 'missing_translation', 'empty_objectives']));
    });

    test('publishing report scores content readiness when the quality checklist passes', () {
      final service = ContentManagementService();
      final report = service.buildPublishingReport(
        letters: const [LetterContent(id: 'a', character: 'अ', romanization: 'a', audio: 'audio/a.mp3', exampleWord: 'अमृत', image: 'images/a.png', difficulty: 'beginner')],
        words: const [WordContent(id: 'w1', nepaliWord: 'आमा', romanization: 'aamaa', englishMeaning: 'mother', image: 'images/amma.png', audio: 'audio/amma.mp3', category: 'family')],
        lessons: const [
          LessonContentDraft(
            id: 'lesson-ready',
            title: 'Ready Lesson',
            level: 'beginner',
            activities: ['listen', 'quiz'],
            rewards: ['10 XP'],
            prerequisites: [],
            status: 'draft',
            version: '1.0.0',
            objectives: ['Recognize the letter'],
            vocabulary: ['आमा'],
            romanization: 'aamaa',
            englishMeaning: 'mother',
            images: ['images/lesson.png'],
            audio: ['audio/lesson.mp3'],
            tracingActivity: true,
            speakingPractice: true,
            flashCards: true,
            miniGame: true,
            quiz: true,
            reviewActivity: true,
            reward: '10 XP',
            quizReference: 'quiz-1',
            translations: {'ne': 'आमा', 'en': 'mother'},
          ),
        ],
        stories: const [StoryContent(id: 's1', title: 'Story', text: 'Hello', audio: 'audio/story.mp3', characters: ['Child'], vocabulary: ['आमा'])],
        culture: const [CultureContent(id: 'c1', category: 'festival', description: 'Dashain', images: ['images/festival.png'], audio: 'audio/festival.mp3')],
      );

      expect(report.isPublishable, isTrue);
      expect(report.qualityScore, greaterThan(70));
      expect(report.checklist, contains('Audio verified'));
    });
  });
}
