import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/conversation/data/offline_conversation_engine.dart';

void main() {
  test('returns a positive response for a matching child answer', () async {
    final engine = OfflineConversationEngine();

    final result = await engine.evaluate(
      expectedAnswer: 'नमस्ते',
      childAnswer: 'नमस्ते',
      attempts: 1,
    );

    expect(result.score, greaterThan(0.9));
    expect(result.feedback, contains('धेरै राम्रो'));
  });

  test('returns a supportive retry response for a missing answer', () async {
    final engine = OfflineConversationEngine();

    final result = await engine.evaluate(
      expectedAnswer: 'नमस्ते',
      childAnswer: '',
      attempts: 1,
    );

    expect(result.score, lessThan(0.5));
    expect(result.feedback, contains('Try speaking'));
  });
}
