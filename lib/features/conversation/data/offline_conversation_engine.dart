import '../domain/conversation_engine.dart';
import '../domain/response.dart';

class OfflineConversationEngine implements ConversationEngine {
  @override
  Future<ConversationResponse> evaluate({
    required String expectedAnswer,
    required String? childAnswer,
    required int attempts,
  }) async {
    final normalizedExpected = expectedAnswer.trim();
    final normalizedChild = (childAnswer ?? '').trim();

    if (normalizedChild.isEmpty) {
      return const ConversationResponse(
        score: 0.4,
        feedback: 'Try speaking a simple answer.',
        tips: ['Listen carefully', 'Repeat the sentence'],
        isOffline: true,
      );
    }

    if (normalizedChild == normalizedExpected ||
        normalizedChild.contains(normalizedExpected) ||
        normalizedExpected.contains(normalizedChild)) {
      return const ConversationResponse(
        score: 0.95,
        feedback: 'धेरै राम्रो! Great job!',
        tips: ['Keep going', 'Try one more sentence'],
        isOffline: true,
      );
    }

    return ConversationResponse(
      score: attempts > 2 ? 0.55 : 0.7,
      feedback: attempts > 2 ? 'Try again slowly.' : 'Great effort! Try one more time.',
      tips: ['Repeat the sentence', 'Use the hint'],
      isOffline: true,
    );
  }
}
