import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/domain/lesson.dart';
import 'package:nepali_learning_app/features/learn/domain/lesson_content_model.dart';

void main() {
  group('LessonContentModel', () {
    test('converts an existing lesson into a reusable content model', () {
      const lesson = Lesson(
        id: 'vowel-a',
        title: 'अ',
        description: 'Meet the first Nepali vowel.',
        level: 'Beginner',
        estimatedMinutes: 8,
        icon: 'अ',
        category: 'vowels',
        module: 'स्वर',
        difficulty: 'beginner',
        characters: ['अ'],
        words: ['अमृत'],
        audioReferences: ['audio/vowel-a.mp3'],
        images: ['images/vowel-a.png'],
        romanization: 'a',
        exampleWord: 'अनार',
        englishMeaning: 'A short vowel sound',
        activities: ['listen', 'practice'],
        quizData: ['Pick the correct sound'],
        reward: '10 XP • 1 star',
      );

      final content = LessonContentModel.fromLesson(lesson);

      expect(content.id, 'vowel-a');
      expect(content.title, 'अ');
      expect(content.category, 'vowels');
      expect(content.items, contains('अ'));
      expect(content.audioPath, 'audio/vowel-a.mp3');
      expect(content.imagePath, 'images/vowel-a.png');
    });
  });
}
