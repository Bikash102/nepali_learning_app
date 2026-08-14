import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/voice/data/offline_pronunciation_analysis_service.dart';

void main() {
  group('OfflinePronunciationAnalysisService', () {
    late OfflinePronunciationAnalysisService service;

    setUp(() {
      service = OfflinePronunciationAnalysisService();
    });

    test('returns encouraging feedback when no speech was recognized', () async {
      final result = await service.analyze(
        targetText: 'म',
        recognizedText: '',
        recordingPath: null,
        attempts: 1,
      );

      expect(result.feedback, contains('Try again'));
      expect(result.score, lessThan(0.7));
      expect(result.tips, contains('Take a breath.'));
    });

    test('returns a high-confidence result for an exact match', () async {
      final result = await service.analyze(
        targetText: 'म',
        recognizedText: 'म',
        recordingPath: null,
        attempts: 1,
      );

      expect(result.score, greaterThanOrEqualTo(0.85));
      expect(result.feedback, contains('Excellent'));
      expect(result.tips, contains('Keep a calm breath.'));
    });
  });
}
