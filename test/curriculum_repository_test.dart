import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';

void main() {
  test(
    'curriculum repository exposes beginner lessons with progression metadata',
    () {
      final repository = ContentRepository();
      final lessons = repository.getAllLessons();

      expect(lessons.length, greaterThan(20));
      expect(lessons.any((lesson) => lesson.id == 'vowel-a'), isTrue);
      expect(lessons.any((lesson) => lesson.id == 'consonant-ka'), isTrue);
      expect(
        lessons.any((lesson) => lesson.id == 'vocabulary-animals'),
        isTrue,
      );

      final firstLesson = lessons.firstWhere(
        (lesson) => lesson.id == 'vowel-a',
      );
      expect(firstLesson.module, 'स्वर');
      expect(firstLesson.category, 'vowels');
      expect(firstLesson.prerequisiteLessonId, isNull);
    },
  );
}
