import 'pronunciation_result.dart';

abstract class PronunciationAnalysisService {
  Future<PronunciationResult> analyze({
    required String targetText,
    required String? recognizedText,
    required String? recordingPath,
    required int attempts,
  });
}
