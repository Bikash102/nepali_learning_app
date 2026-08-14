import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';

void main() {
  group('Gamified learning engine', () {
    test('exposes gamified content and reward metadata', () {
      final repository = ContentRepository();
      final lessons = repository.getGamifiedLessons();

      final ids = lessons.map((lesson) => lesson.id).toSet();
      expect(ids.length, lessons.length);

      final letterHunt = lessons.where((lesson) => lesson.id == 'game-letter-hunt').single;
      expect(letterHunt.category, 'games');
      expect(letterHunt.reward, contains('XP'));
      expect(letterHunt.activities, contains('game'));

      final storyAdventure = lessons.where((lesson) => lesson.id == 'game-story-adventure').single;
      expect(storyAdventure.exampleSentence, contains('आमा'));
      expect(storyAdventure.quizData, contains('Choose the right sentence'));
    });
  });
}
