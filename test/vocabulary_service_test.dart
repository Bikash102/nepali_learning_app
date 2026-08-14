import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learning/services/vocabulary_service.dart';

void main() {
  test('VocabularyService returns words by letter and search filters', () {
    final service = VocabularyService();
    final words = service.getWordsForLetter('क');
    final filtered = service.searchWords(query: 'book', category: 'School');

    expect(words, isNotEmpty);
    expect(filtered, isNotEmpty);
    expect(filtered.first.spelling, 'किताब');
  });
}
