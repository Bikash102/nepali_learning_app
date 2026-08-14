import '../domain/pronunciation_feedback_provider.dart';

class LocalRuleBasedFeedbackProvider implements PronunciationFeedbackProvider {
  @override
  String getFeedback({
    required bool hasRecording,
    required bool isRetry,
    required int practiceCount,
    required int recordingDurationSeconds,
  }) {
    if (!hasRecording) {
      return isRetry ? 'Listen again and try one more time.' : 'Good start! Let\'s try the sound together.';
    }

    if (practiceCount >= 3) {
      return 'Great job! You are improving.';
    }

    if (recordingDurationSeconds >= 3) {
      return 'Good try! Keep the rhythm steady.';
    }

    return 'Nice work! Listen again and practice.';
  }
}
