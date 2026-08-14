class SpeakingExercise {
  const SpeakingExercise({
    required this.id,
    required this.lessonId,
    required this.targetText,
    required this.romanization,
    required this.audioPath,
    required this.difficulty,
    required this.practiceCount,
  });

  final String id;
  final String lessonId;
  final String targetText;
  final String romanization;
  final String audioPath;
  final String difficulty;
  final int practiceCount;
}
