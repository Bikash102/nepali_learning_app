import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learning/services/lesson_content_engine.dart';

void main() {
  test('LessonContentEngine returns a complete lesson for the base letter', () {
    final engine = LessonContentEngine();
    final lesson = engine.getLesson('ka');

    expect(lesson.letter, 'क');
    expect(lesson.romanization, 'ka');
    expect(lesson.exampleWord, 'कमल');
    expect(lesson.matraForms, isNotEmpty);
    expect(lesson.quizOptions, isNotEmpty);
  });
}
