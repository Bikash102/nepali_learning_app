import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/content_ai/application/ai_tutor_service.dart';
import 'package:nepali_learning_app/features/content_ai/domain/ai_tutor_models.dart';

void main() {
  group('AiTutorService', () {
    test('returns a safe and encouraging response', () {
      final service = AiTutorService();
      final response = service.respondToChild(
        const TutorContext(
          ageGroup: '5-6',
          skillLevel: 'beginner',
          learningPace: 'steady',
          interests: ['letters'],
          previousMistakes: ['pronunciation'],
          currentLessonId: 'vowel-a',
          isOffline: false,
        ),
        'नमस्ते',
      );

      expect(response.turns, isNotEmpty);
      expect(response.shouldEscalate, isFalse);
      expect(response.suggestions, isNotEmpty);
    });

    test('builds a persona that is age-appropriate', () {
      final service = AiTutorService();
      final persona = service.buildPersona('3-4');
      expect(persona.ageAppropriateTone, isTrue);
      expect(persona.personality, contains('friendly'));
    });
  });
}
