import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/progress_repository.dart';
import 'package:nepali_learning_app/features/learn/domain/learning_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('persists progress across repository instances', () async {
    SharedPreferences.setMockInitialValues({});
    final first = SharedPreferencesProgressRepository();
    await first.saveProgress(
      const LearningProgress(
        lessonId: 'alphabet-adventure',
        completed: true,
        streak: 2,
        lastUpdatedAt: null,
      ),
    );

    final second = SharedPreferencesProgressRepository();
    final progress = await second.getProgress('alphabet-adventure');

    expect(progress, isNotNull);
    expect(progress!.completed, isTrue);
    expect(progress.streak, 2);
  });
}
