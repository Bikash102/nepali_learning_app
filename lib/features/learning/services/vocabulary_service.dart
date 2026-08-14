import '../models/vocabulary_word.dart';

class VocabularyService {
  List<VocabularyWord> getWordsForLetter(String letter) {
    return _starterWords.where((word) => word.letter == letter).toList();
  }

  List<VocabularyWord> searchWords({String? query, String? category, String? difficulty}) {
    final normalizedQuery = query?.toLowerCase() ?? '';
    return _starterWords.where((word) {
      final matchesQuery = normalizedQuery.isEmpty ||
          word.spelling.contains(normalizedQuery) ||
          word.englishMeaning.toLowerCase().contains(normalizedQuery) ||
          word.romanization.contains(normalizedQuery);
      final matchesCategory = category == null || category.isEmpty || word.category == category;
      final matchesDifficulty = difficulty == null || difficulty.isEmpty || word.difficulty == difficulty;
      return matchesQuery && matchesCategory && matchesDifficulty;
    }).toList();
  }

  List<VocabularyWord> getWordsByCategory(String category) {
    return _starterWords.where((word) => word.category == category).toList();
  }

  List<String> getCategories() {
    return _starterWords.map((word) => word.category).toSet().toList();
  }

  static const List<VocabularyWord> _starterWords = [
    VocabularyWord(
      id: 'kamal',
      spelling: 'कमल',
      romanization: 'kamal',
      englishMeaning: 'Lotus',
      category: 'Nature',
      difficulty: 'beginner',
      imagePath: 'images/ka.png',
      audioPath: 'audio/ka.mp3',
      exampleSentence: 'यो कमल हो।',
      grammarTags: ['noun', 'nature'],
      relatedWords: ['कमल', 'काग'],
      letter: 'क',
      matra: 'a',
    ),
    VocabularyWord(
      id: 'kag',
      spelling: 'काग',
      romanization: 'kaag',
      englishMeaning: 'Crow',
      category: 'Animals',
      difficulty: 'beginner',
      imagePath: 'images/ka.png',
      audioPath: 'audio/ka.mp3',
      exampleSentence: 'काग उड्छ।',
      grammarTags: ['noun', 'animal'],
      relatedWords: ['काग', 'कागजी'],
      letter: 'क',
      matra: 'a',
    ),
    VocabularyWord(
      id: 'kitaab',
      spelling: 'किताब',
      romanization: 'kitaab',
      englishMeaning: 'Book',
      category: 'School',
      difficulty: 'intermediate',
      imagePath: 'images/ka.png',
      audioPath: 'audio/ka.mp3',
      exampleSentence: 'म किताब पढ्छु।',
      grammarTags: ['noun', 'school'],
      relatedWords: ['पढ्नु', 'स्कूल'],
      letter: 'क',
      matra: 'i',
    ),
    VocabularyWord(
      id: 'kukur',
      spelling: 'कुखुरा',
      romanization: 'kukhura',
      englishMeaning: 'Knife',
      category: 'Home',
      difficulty: 'beginner',
      imagePath: 'images/ka.png',
      audioPath: 'audio/ka.mp3',
      exampleSentence: 'कुखुरा घरमा छ।',
      grammarTags: ['noun', 'home'],
      relatedWords: ['घर', 'भान्सा'],
      letter: 'क',
      matra: 'u',
    ),
  ];
}
