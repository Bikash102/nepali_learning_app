import '../domain/pronunciation_analysis_service.dart';
import '../domain/pronunciation_result.dart';
import '../domain/voice_feedback_service.dart';

class OfflinePronunciationAnalysisService
    implements PronunciationAnalysisService, VoiceFeedbackService {
  @override
  Future<PronunciationResult> analyze({
    required String targetText,
    required String? recognizedText,
    required String? recordingPath,
    required int attempts,
  }) async {
    final normalizedTarget = targetText.trim();
    final normalizedRecognized = (recognizedText ?? '').trim();

    double score = 0.55;
    final hasRecognizedSpeech = normalizedRecognized.isNotEmpty;

    if (!hasRecognizedSpeech) {
      score = recordingPath != null ? 0.4 : 0.3;
    } else if (normalizedTarget == normalizedRecognized) {
      score = 0.9;
    } else if (normalizedRecognized.contains(normalizedTarget) ||
        normalizedTarget.contains(normalizedRecognized)) {
      score = 0.75;
    } else if (recordingPath != null) {
      score = 0.6;
    }

    if (attempts > 2) {
      score = (score - 0.05).clamp(0.0, 1.0);
    }

    return PronunciationResult(
      score: score,
      feedback: getFeedback(score: score, attempts: attempts),
      tips: getTips(score: score, attempts: attempts),
      difficulty: score < 0.7 ? 'needs-practice' : 'steady',
      isOffline: true,
      attempts: attempts,
    );
  }

  @override
  String getFeedback({required double score, required int attempts}) {
    if (score >= 0.85) {
      return 'Excellent! Great job!';
    }
    if (score >= 0.7) {
      return 'Great job! Keep going.';
    }
    if (attempts >= 3) {
      return 'Try again slowly. You are learning.';
    }
    if (score < 0.5) {
      return 'Try again slowly. Take a breath.';
    }
    return 'Listen carefully and practice this sound.';
  }

  @override
  List<String> getTips({required double score, required int attempts}) {
    if (score >= 0.85) {
      return ['Keep a calm breath.', 'Try the sound one more time.'];
    }
    if (attempts >= 3) {
      return ['Say it slowly.', 'Repeat the sound after the audio.'];
    }
    if (score < 0.5) {
      return ['Take a breath.', 'Match the sound slowly.'];
    }
    return ['Listen carefully.', 'Practice this sound with a smile.'];
  }
}
