import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learning/services/grammar_service.dart';
import 'package:nepali_learning_app/features/learning/services/reading_service.dart';

void main() {
  test('ReadingService returns starter sentences and stories', () {
    final readingService = ReadingService();
    final sentences = readingService.getSentencesForLevel('level-1');
    final stories = readingService.getStories();

    expect(sentences, isNotEmpty);
    expect(stories, isNotEmpty);
  });

  test('GrammarService returns beginner grammar concepts', () {
    final grammarService = GrammarService();
    final grammar = grammarService.getGrammarForLevel('beginner');

    expect(grammar, isNotEmpty);
    expect(grammar.first.name, 'Noun');
  });
}
