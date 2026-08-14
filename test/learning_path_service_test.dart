import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/learning_path_service.dart';
import 'package:nepali_learning_app/features/learn/domain/lesson.dart';

void main() {
  late LearningPathService service;

  setUp(() {
    service = const LearningPathService();
  });

  test('unlocks a lesson when its prerequisite is complete', () {
    final lesson = const Lesson(
      id: 'vowel-aa',
      title: 'आ',
      description: 'A lesson',
      level: 'Beginner',
      estimatedMinutes: 8,
      icon: 'आ',
      category: 'vowels',
      prerequisiteLessonId: 'vowel-a',
    );

    expect(service.isLessonUnlocked(lesson, {'vowel-a'}), isTrue);
    expect(service.isLessonUnlocked(lesson, const <String>{}), isFalse);
  });

  test('returns the next available lesson from the course order', () {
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
      const Lesson(
        id: 'vowel-i',
        title: 'इ',
        description: 'A lesson',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'इ',
        category: 'vowels',
        prerequisiteLessonId: 'vowel-aa',
      ),
    ];

    final nextLesson = service.getNextLesson(
      lessons: lessons,
      completedLessonIds: {'vowel-a'},
    );

    expect(nextLesson, isNotNull);
    expect(nextLesson!.id, 'vowel-aa');
  });
}
