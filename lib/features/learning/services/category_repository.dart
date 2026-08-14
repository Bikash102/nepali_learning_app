import 'word_repository.dart';

class CategoryRepository {
  final WordRepository _wordRepository = WordRepository();

  List<String> getCategories() {
    return _wordRepository.getCategories();
  }
}
