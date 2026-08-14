import '../domain/pronunciation_feedback_provider.dart';
import 'local_rule_based_feedback_provider.dart';

enum PronunciationFeedbackProviderType { localRuleBased, speechToText, aiScoring }

class PronunciationFeedbackProviderFactory {
  static PronunciationFeedbackProvider create(PronunciationFeedbackProviderType type) {
    switch (type) {
      case PronunciationFeedbackProviderType.localRuleBased:
        return LocalRuleBasedFeedbackProvider();
      case PronunciationFeedbackProviderType.speechToText:
        return _SpeechToTextFeedbackProvider();
      case PronunciationFeedbackProviderType.aiScoring:
        return _AiScoringFeedbackProvider();
    }
  }
}

class _SpeechToTextFeedbackProvider implements PronunciationFeedbackProvider {
  @override
  String getFeedback({
    required bool hasRecording,
    required bool isRetry,
    required int practiceCount,
    required int recordingDurationSeconds,
  }) {
    return 'Listening closely to the words. Keep going!';
  }
}

class _AiScoringFeedbackProvider implements PronunciationFeedbackProvider {
  @override
  String getFeedback({
    required bool hasRecording,
    required bool isRetry,
    required int practiceCount,
    required int recordingDurationSeconds,
  }) {
    return 'AI feedback will help you improve soon.';
  }
}
