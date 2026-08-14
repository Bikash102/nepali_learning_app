import 'response.dart';

abstract class ConversationEngine {
  Future<ConversationResponse> evaluate({
    required String expectedAnswer,
    required String? childAnswer,
    required int attempts,
  });
}
