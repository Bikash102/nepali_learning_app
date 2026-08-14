import '../models/vocabulary_word.dart';
import 'vocabulary_service.dart';

class WordRepository {
  final VocabularyService _service = VocabularyService();

  List<VocabularyWord> getWordsForLetter(String letter) {
    return _service.getWordsForLetter(letter);
  }

  List<VocabularyWord> search({String? query, String? category, String? difficulty}) {
    return _service.searchWords(query: query, category: category, difficulty: difficulty);
  }

  List<VocabularyWord> getByCategory(String category) {
    return _service.getWordsByCategory(category);
  }

  List<String> getCategories() {
    return _service.getCategories();
  }
}
