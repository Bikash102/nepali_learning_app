class PronunciationResult {
  const PronunciationResult({
    required this.score,
    required this.feedback,
    required this.tips,
    required this.difficulty,
    required this.isOffline,
    required this.attempts,
  });

  final double score;
  final String feedback;
  final List<String> tips;
  final String difficulty;
  final bool isOffline;
  final int attempts;
}
