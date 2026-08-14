import '../domain/pronunciation_feedback_provider.dart';

class SpeakingPracticeSessionState {
  const SpeakingPracticeSessionState({
    required this.hasRecording,
    required this.practiceCount,
    required this.feedback,
    required this.seconds,
    required this.isRecording,
  });

  final bool hasRecording;
  final int practiceCount;
  final String feedback;
  final int seconds;
  final bool isRecording;
}

class SpeakingPracticeSessionController {
  SpeakingPracticeSessionController({required PronunciationFeedbackProvider feedbackProvider})
      : _feedbackProvider = feedbackProvider;

  final PronunciationFeedbackProvider _feedbackProvider;

  SpeakingPracticeSessionState startRecording() {
    return const SpeakingPracticeSessionState(
      hasRecording: false,
      practiceCount: 0,
      feedback: 'Get ready to speak.',
      seconds: 0,
      isRecording: true,
    );
  }

  SpeakingPracticeSessionState handleRecordingCompleted({
    required int seconds,
    required int practiceCount,
    required bool isRetry,
  }) {
    final nextPracticeCount = practiceCount + 1;
    final feedback = _feedbackProvider.getFeedback(
      hasRecording: true,
      isRetry: isRetry,
      practiceCount: nextPracticeCount,
      recordingDurationSeconds: seconds,
    );

    return SpeakingPracticeSessionState(
      hasRecording: true,
      practiceCount: nextPracticeCount,
      feedback: feedback,
      seconds: seconds,
      isRecording: false,
    );
  }

  SpeakingPracticeSessionState resetPractice() {
    return const SpeakingPracticeSessionState(
      hasRecording: false,
      practiceCount: 0,
      feedback: 'Good start! Let\'s try the sound together.',
      seconds: 0,
      isRecording: false,
    );
  }
}
