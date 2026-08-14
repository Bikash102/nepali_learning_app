import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/progress_use_case.dart';
import 'package:nepali_learning_app/features/learn/data/progress_repository.dart';
import 'package:nepali_learning_app/features/learn/domain/learning_progress.dart';

void main() {
  test('marks a lesson as completed and updates streak', () async {
    final repository = InMemoryProgressRepository();
    final useCase = ProgressUseCase(repository: repository);

    await useCase.markLessonCompleted('alphabet-adventure');

    final progress = await useCase.getProgress('alphabet-adventure');

    expect(progress, isNotNull);
    expect(progress!.completed, isTrue);
    expect(progress.streak, 1);
  });

  test('getSummary returns completed lessons, stars, and XP from progress data', () async {
    final repository = InMemoryProgressRepository();
    await repository.saveProgress(
      LearningProgress(lessonId: 'one', completed: true, streak: 1, lastUpdatedAt: DateTime.now()),
    );
    await repository.saveProgress(
      LearningProgress(lessonId: 'two', completed: true, streak: 1, lastUpdatedAt: DateTime.now()),
    );
    await repository.saveProgress(
      LearningProgress(lessonId: 'three', completed: false, streak: 0, lastUpdatedAt: DateTime.now()),
    );

    final useCase = ProgressUseCase(repository: repository);
    final summary = await useCase.getSummary();

    expect(summary.completedLessons, 2);
    expect(summary.stars, 2);
    expect(summary.xp, 20);
  });
}
