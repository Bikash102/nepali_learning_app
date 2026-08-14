abstract class VoiceFeedbackService {
  String getFeedback({required double score, required int attempts});
  List<String> getTips({required double score, required int attempts});
}
