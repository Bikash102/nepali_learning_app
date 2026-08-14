class LetterLearningLesson {
  const LetterLearningLesson({
    required this.id,
    required this.letter,
    required this.romanization,
    required this.englishMeaning,
    required this.exampleWord,
    required this.exampleSentence,
    required this.exampleWordMeaning,
    required this.audioPath,
    required this.imagePath,
    required this.matraForms,
    required this.quizOptions,
  });

  final String id;
  final String letter;
  final String romanization;
  final String englishMeaning;
  final String exampleWord;
  final String exampleSentence;
  final String exampleWordMeaning;
  final String audioPath;
  final String imagePath;
  final List<MatraForm> matraForms;
  final List<String> quizOptions;
}

class MatraForm {
  const MatraForm({
    required this.form,
    required this.romanization,
    required this.exampleWord,
    required this.audioPath,
  });

  final String form;
  final String romanization;
  final String exampleWord;
  final String audioPath;
}
