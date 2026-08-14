class LessonFlow {
  const LessonFlow({
    required this.id,
    required this.title,
    required this.letter,
    required this.explanation,
    required this.audioHint,
    required this.quizQuestion,
    required this.quizOptions,
    required this.rewardMessage,
  });

  final String id;
  final String title;
  final String letter;
  final String explanation;
  final String audioHint;
  final String quizQuestion;
  final List<String> quizOptions;
  final String rewardMessage;
}
