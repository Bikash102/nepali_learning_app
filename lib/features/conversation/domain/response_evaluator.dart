import 'response.dart';

abstract class ResponseEvaluator {
  ConversationResponse evaluate({
    required String expectedAnswer,
    required String? childAnswer,
    required int attempts,
  });
}
