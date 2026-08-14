import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/content_ai/application/ai_foundation_service.dart';

void main() {
  test('creates safe AI responses and recommendations for learners', () {
    const service = AiFoundationService();
    const profile = AiLearningProfile(
      level: 'beginner',
      knownVocabulary: ['अ', 'आ'],
      struggles: ['मात्रा'],
      preferredLanguage: 'en',
      ageGroup: '3-5',
    );

    final response = service.respondToConversation(
      prompt: 'What is Dashain?',
      profile: profile,
      history: const [AiConversationTurn(role: 'user', message: 'Hello', language: 'en')],
    );
    final pronunciation = service.generatePronunciationFeedback(word: 'आ', confidence: 0.3);
    final recommendation = service.recommendNextStep(profile: profile);

    expect(response.safetyStatus, 'safe');
    expect(pronunciation.message, contains('practice'));
    expect(recommendation.message, contains('review'));
    expect(service.buildStoryPrompt(level: 'beginner', knownVocabulary: const ['क', 'म'], theme: 'family'), contains('story'));
    expect(service.buildQuizPrompt(lesson: 'letters', weakAreas: const ['मात्रा']), contains('quiz'));
  });
}
