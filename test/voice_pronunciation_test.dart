import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/voice/data/offline_pronunciation_analysis_service.dart';

void main() {
  test('returns encouraging feedback for a good pronunciation attempt', () async {
    final service = OfflinePronunciationAnalysisService();

    final result = await service.analyze(
      targetText: 'क',
      recognizedText: 'क',
      recordingPath: 'child_recording.wav',
      attempts: 1,
    );

    expect(result.score, greaterThanOrEqualTo(0.8));
    expect(result.feedback, contains('Excellent'));
    expect(result.tips, isNotEmpty);
  });

  test('returns a gentle retry message for weaker attempts', () async {
    final service = OfflinePronunciationAnalysisService();

    final result = await service.analyze(
      targetText: 'ख',
      recognizedText: 'क',
      recordingPath: null,
      attempts: 3,
    );

    expect(result.score, lessThan(0.8));
    expect(result.feedback, contains('Try again'));
  });
}
