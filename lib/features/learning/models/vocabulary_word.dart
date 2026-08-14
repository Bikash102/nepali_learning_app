class VocabularyWord {
  const VocabularyWord({
    required this.id,
    required this.spelling,
    required this.romanization,
    required this.englishMeaning,
    required this.category,
    required this.difficulty,
    required this.imagePath,
    required this.audioPath,
    required this.exampleSentence,
    required this.grammarTags,
    required this.relatedWords,
    required this.letter,
    required this.matra,
  });

  final String id;
  final String spelling;
  final String romanization;
  final String englishMeaning;
  final String category;
  final String difficulty;
  final String imagePath;
  final String audioPath;
  final String exampleSentence;
  final List<String> grammarTags;
  final List<String> relatedWords;
  final String letter;
  final String matra;
}
