import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/voice/application/local_rule_based_feedback_provider.dart';
import 'package:nepali_learning_app/features/voice/application/speaking_practice_session_controller.dart';

void main() {
  group('SpeakingPracticeSessionController', () {
    test('increments the practice count and returns encouraging feedback after a completed take', () {
      final controller = SpeakingPracticeSessionController(
        feedbackProvider: LocalRuleBasedFeedbackProvider(),
      );

      final result = controller.handleRecordingCompleted(
        seconds: 4,
        practiceCount: 0,
        isRetry: false,
      );

      expect(result.practiceCount, 1);
      expect(result.hasRecording, isTrue);
      expect(result.feedback, contains('Good try'));
    });
  });
}
