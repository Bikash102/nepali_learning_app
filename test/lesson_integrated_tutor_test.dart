import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/content_ai/application/lesson_integrated_tutor_service.dart';
import 'package:nepali_learning_app/features/content_ai/domain/ai_tutor_models.dart';

void main() {
  group('LessonIntegratedTutorService', () {
    test('uses real lesson data for tutor guidance', () {
      final service = LessonIntegratedTutorService();
      final response = service.respondWithLesson(
        TutorContext(
          ageGroup: '5-6',
          skillLevel: 'beginner',
          learningPace: 'steady',
          interests: ['letters'],
          previousMistakes: const ['pronunciation'],
          currentLessonId: 'vowel-a',
          isOffline: false,
        ),
        'teach me',
      );

      expect(response.turns, isNotEmpty);
      expect(response.turns.any((turn) => turn.message.contains('अ')), isTrue);
      expect(response.suggestions, isNotEmpty);
    });
  });
}
