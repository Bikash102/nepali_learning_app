abstract class PronunciationFeedbackProvider {
  String getFeedback({
    required bool hasRecording,
    required bool isRetry,
    required int practiceCount,
    required int recordingDurationSeconds,
  });
}
