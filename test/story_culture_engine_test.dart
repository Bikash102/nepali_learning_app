import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';

void main() {
  group('Story and culture learning engine', () {
    test('exposes story, cultural, and family lessons with rich metadata', () {
      final repository = ContentRepository();
      final lessons = repository.getStoryAndCultureLessons();

      final ids = lessons.map((lesson) => lesson.id).toSet();
      expect(ids.length, lessons.length);

      final story = lessons.where((lesson) => lesson.id == 'story-family').single;
      expect(story.category, 'stories');
      expect(story.exampleSentence, contains('मेरो परिवार'));
      expect(story.romanization, contains('mero')); 

      final festival = lessons.where((lesson) => lesson.id == 'culture-dashain').single;
      expect(festival.category, 'culture');
      expect(festival.englishMeaning, contains('Festival'));

      final family = lessons.where((lesson) => lesson.id == 'culture-family-values').single;
      expect(family.words, contains('आमा'));
      expect(family.englishMeaning, contains('Values'));
    });
  });
}
