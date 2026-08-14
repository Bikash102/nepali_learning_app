import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/lesson_use_case.dart';

void main() {
  test('returns a lesson by id from the content layer', () {
    final useCase = LessonUseCase();

    final lesson = useCase.getLessonById('vowel-a');

    expect(lesson.title, 'अ');
    expect(lesson.category, 'vowels');
  });
}
