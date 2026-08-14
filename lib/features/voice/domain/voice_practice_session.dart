class VoicePracticeSession {
  const VoicePracticeSession({
    required this.lessonId,
    required this.targetText,
    required this.recordingPath,
    required this.score,
    required this.feedback,
    required this.attempts,
    required this.timestamp,
  });

  final String lessonId;
  final String targetText;
  final String? recordingPath;
  final double score;
  final String feedback;
  final int attempts;
  final DateTime timestamp;
}
