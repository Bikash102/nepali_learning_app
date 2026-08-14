import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/learning_path_service.dart';
import 'package:nepali_learning_app/features/learn/application/next_recommended_lesson_service.dart';
import 'package:nepali_learning_app/features/learn/application/lesson_session_service.dart';
import 'package:nepali_learning_app/features/learn/domain/lesson.dart';

void main() {
  late NextRecommendedLessonService service;

  setUp(() {
    service = NextRecommendedLessonService(
      learningPathService: const LearningPathService(),
    );
  });

  test('resumes an unfinished lesson when a session exists', () {
    final lessons = [
      const Lesson(
        id: 'vowel-a',
        title: 'अ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'अ',
        category: 'vowels',
      ),
      const Lesson(
        id: 'vowel-aa',
        title: 'आ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'आ',
        category: 'vowels',
        prerequisiteLessonId: 'vowel-a',
      ),
    ];

    final recommendation = service.getRecommendation(
      lessons: lessons,
      completedLessonIds: const <String>{},
      sessions: {
        'vowel-a': LessonSession(
          lessonId: 'vowel-a',
          currentStep: 2,
          completed: false,
          lastUpdatedAt: DateTime(2024),
        ),
      },
      profile: null,
    );

    expect(recommendation.kind, RecommendationKind.resumeLesson);
    expect(recommendation.lesson?.id, 'vowel-a');
  });

  test('returns the next unlocked lesson after completed lessons', () {
    final lessons = [
      const Lesson(
        id: 'vowel-a',
        title: 'अ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'अ',
        category: 'vowels',
      ),
      const Lesson(
        id: 'vowel-aa',
        title: 'आ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'आ',
        category: 'vowels',
        prerequisiteLessonId: 'vowel-a',
      ),
    ];

    final recommendation = service.getRecommendation(
      lessons: lessons,
      completedLessonIds: {'vowel-a'},
      sessions: const {},
      profile: null,
    );

    expect(recommendation.kind, RecommendationKind.nextLesson);
    expect(recommendation.lesson?.id, 'vowel-aa');
  });

  test('does not recommend a locked lesson before its prerequisite is complete', () {
    final lessons = [
      const Lesson(
        id: 'vowel-a',
        title: 'अ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'अ',
        category: 'vowels',
      ),
      const Lesson(
        id: 'vowel-aa',
        title: 'आ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'आ',
        category: 'vowels',
        prerequisiteLessonId: 'vowel-a',
      ),
    ];

    final recommendation = service.getRecommendation(
      lessons: lessons,
      completedLessonIds: const <String>{},
      sessions: const {},
      profile: null,
    );

    expect(recommendation.kind, RecommendationKind.nextLesson);
    expect(recommendation.lesson?.id, 'vowel-a');
  });

  test('recommends a review lesson when all lessons are already complete', () {
    final lessons = [
      const Lesson(
        id: 'vowel-a',
        title: 'अ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'अ',
        category: 'vowels',
      ),
      const Lesson(
        id: 'vowel-aa',
        title: 'आ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'आ',
        category: 'vowels',
        prerequisiteLessonId: 'vowel-a',
      ),
    ];

    final recommendation = service.getRecommendation(
      lessons: lessons,
      completedLessonIds: {'vowel-a', 'vowel-aa'},
      sessions: const {},
      profile: null,
    );

    expect(recommendation.kind, RecommendationKind.reviewLesson);
    expect(recommendation.lesson?.id, 'vowel-a');
  });

  test('falls back to daily practice for empty progress', () {
    final recommendation = service.getRecommendation(
      lessons: const [
        Lesson(
          id: 'vowel-a',
          title: 'अ',
          description: 'A lesson',
          level: 'Beginner',
          estimatedMinutes: 8,
          icon: 'अ',
          category: 'vowels',
        ),
      ],
      completedLessonIds: const <String>{},
      sessions: const {},
      profile: null,
    );

    expect(recommendation.kind, RecommendationKind.nextLesson);
    expect(recommendation.lesson?.id, 'vowel-a');
  });
}
