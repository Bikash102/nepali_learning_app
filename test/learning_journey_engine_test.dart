import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/learning_journey_service.dart';
import 'package:nepali_learning_app/features/learn/application/review_scheduler_service.dart';
import 'package:nepali_learning_app/features/learn/domain/lesson.dart';
import 'package:nepali_learning_app/features/learn/domain/learning_world.dart';

void main() {
  group('Learning journey engine', () {
    test('builds worlds and marks the current world based on progress', () {
      final service = LearningJourneyService();
      final lessons = <Lesson>[
        const Lesson(
          id: 'vowel-a',
          title: 'अ',
          description: 'First vowel',
          level: 'Beginner',
          estimatedMinutes: 8,
          icon: 'अ',
          category: 'vowels',
          module: 'स्वर',
          prerequisiteLessonId: null,
        ),
        const Lesson(
          id: 'vowel-aa',
          title: 'आ',
          description: 'Second vowel',
          level: 'Beginner',
          estimatedMinutes: 8,
          icon: 'आ',
          category: 'vowels',
          module: 'स्वर',
          prerequisiteLessonId: 'vowel-a',
        ),
        const Lesson(
          id: 'word-amma',
          title: 'आमा',
          description: 'Mother',
          level: 'Beginner',
          estimatedMinutes: 8,
          icon: '👩',
          category: 'words',
          module: 'शब्द',
          prerequisiteLessonId: 'vowel-aa',
        ),
      ];

      final worlds = service.buildWorlds(
        lessons: lessons,
        completedLessonIds: {'vowel-a'},
      );

      expect(worlds.length, 9);
      final firstWorld = worlds.firstWhere((world) => world.id == 'world-vowels');
      expect(firstWorld.status, LearningWorldStatus.current);
      final wordsWorld = worlds.firstWhere((world) => world.id == 'world-words');
      expect(wordsWorld.status, LearningWorldStatus.locked);
      final cultureWorld = worlds.firstWhere((world) => world.id == 'world-culture');
      expect(cultureWorld.status, LearningWorldStatus.locked);
    });

    test('creates review items for weak vocabulary and pronunciation', () {
      final service = ReviewSchedulerService();
      final reviewItems = service.buildReviewQueue(
        completedLessonIds: {'vowel-a'},
        quizAccuracyByLesson: {'vowel-a': 0.55},
        pronunciationPracticeCountByLesson: {'vowel-a': 1},
        weakVocabulary: const ['आमा', 'कुकुर'],
      );

      expect(reviewItems, isNotEmpty);
      expect(reviewItems.any((item) => item.kind == 'pronunciation' || item.kind == 'vocabulary'), isTrue);
    });

    test('provides the full lesson flow phases', () {
      final service = LearningJourneyService();
      final phases = service.buildLessonFlowPhases();
      expect(phases.length, 10);
      expect(phases.first, 'Introduction');
      expect(phases.last, 'Unlock Next Lesson');
    });
  });
}
