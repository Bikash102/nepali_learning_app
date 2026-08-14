import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';

void main() {
  group('Word builder learning engine', () {
    test('exposes matra, word, sentence, and cultural content with unique ids', () {
      final repository = ContentRepository();
      final lessons = repository.getWordBuilderLessons();

      final ids = lessons.map((lesson) => lesson.id).toSet();
      expect(ids.length, lessons.length);

      final matra = lessons.where((lesson) => lesson.category == 'matras').toList();
      final words = lessons.where((lesson) => lesson.category == 'words').toList();
      final sentences = lessons.where((lesson) => lesson.category == 'sentences').toList();
      final cultures = lessons.where((lesson) => lesson.category == 'culture').toList();

      expect(matra.isNotEmpty, isTrue);
      expect(words.isNotEmpty, isTrue);
      expect(sentences.isNotEmpty, isTrue);
      expect(cultures.isNotEmpty, isTrue);

      final kamal = lessons.where((lesson) => lesson.id == 'word-kamal').single;
      expect(kamal.romanization, 'kamal');
      expect(kamal.exampleWord, 'कमल');
      expect(kamal.englishMeaning, 'Lotus');
      expect(kamal.syllableBreakdown, containsAll(['कम', 'ल']));

      final house = lessons.where((lesson) => lesson.id == 'sentence-house').single;
      expect(house.exampleSentence, 'यो घर हो।');
      expect(house.exampleSentenceRomanization, 'yo ghar ho.');
    });
  });
}
