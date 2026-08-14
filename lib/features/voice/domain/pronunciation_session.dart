class PronunciationSession {
  const PronunciationSession({
    required this.lessonId,
    required this.targetText,
    required this.practiceCount,
    required this.recordingDurationSeconds,
    required this.feedback,
    required this.timestamp,
    this.recordingPath,
    this.isRecording = false,
    this.hasRecording = false,
    this.hasPlayback = false,
    this.completed = false,
  });

  final String lessonId;
  final String targetText;
  final int practiceCount;
  final int recordingDurationSeconds;
  final String feedback;
  final DateTime timestamp;
  final String? recordingPath;
  final bool isRecording;
  final bool hasRecording;
  final bool hasPlayback;
  final bool completed;
}
