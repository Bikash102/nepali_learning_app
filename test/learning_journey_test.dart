import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nepali_learning_app/features/learn/application/lesson_session_service.dart';
import 'package:nepali_learning_app/features/profile/data/profile_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  group('Learning journey state', () {
    test('lesson session service saves and resumes progress', () async {
      final service = LessonSessionService();
      await service.clearSession('vowel-a');

      await service.saveSession(
        lessonId: 'vowel-a',
        currentStep: 3,
        completed: false,
      );

      final resumed = await service.getSession('vowel-a');

      expect(resumed, isNotNull);
      expect(resumed!.currentStep, 3);
      expect(resumed.completed, isFalse);
    });

    test('profile repository saves the selected profile for the home dashboard', () async {
      final repository = ProfileRepository();
      await repository.clearProfile();
      await repository.saveProfile('Aarav');

      final profile = await repository.getProfile();

      expect(profile, 'Aarav');
    });
  });
}
