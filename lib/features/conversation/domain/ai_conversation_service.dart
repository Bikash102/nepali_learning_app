import 'response.dart';

abstract class AIConversationService {
  Future<ConversationResponse> getNextResponse({
    required String conversationId,
    required String? childInput,
  });
}
