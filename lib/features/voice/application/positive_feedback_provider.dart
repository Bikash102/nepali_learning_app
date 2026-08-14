import '../domain/pronunciation_feedback_provider.dart';

class PositiveFeedbackProvider implements PronunciationFeedbackProvider {
  @override
  String getFeedback({
    required bool hasRecording,
    required bool isRetry,
    required int practiceCount,
    required int recordingDurationSeconds,
  }) {
    if (!hasRecording) {
      if (isRetry) {
        return 'Listen once more and try again.';
      }
      return 'Great effort!';
    }

    if (practiceCount >= 3) {
      return 'Excellent practice!';
    }
    if (practiceCount >= 2) {
      return 'You\'re improving!';
    }
    return 'Nice speaking!';
  }
}
