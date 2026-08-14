import '../data/progress_repository.dart';
import '../domain/learning_progress.dart';
import 'lesson_progress_summary.dart';

class ProgressUseCase {
  ProgressUseCase({ProgressRepositoryContract? repository})
    : _repository = repository ?? SharedPreferencesProgressRepository();

  final ProgressRepositoryContract _repository;

  Future<LearningProgress?> getProgress(String lessonId) async {
    return _repository.getProgress(lessonId);
  }

  Future<void> markLessonCompleted(String lessonId) async {
    final existing = await _repository.getProgress(lessonId);
    final nextStreak = (existing?.completed == true)
        ? existing!.streak
        : (existing?.streak ?? 0) + 1;
    final progress = LearningProgress(
      lessonId: lessonId,
      completed: true,
      streak: nextStreak,
      lastUpdatedAt: DateTime.now(),
    );
    await _repository.saveProgress(progress);
  }

  Future<List<LearningProgress>> getAllProgress() async {
    return _repository.getAllProgress();
  }

  Future<LessonProgressSummary> getSummary() async {
    final progressItems = await getAllProgress();
    final completedLessons = progressItems.where((item) => item.completed).length;
    return LessonProgressSummary(
      completedLessons: completedLessons,
      stars: completedLessons,
      xp: completedLessons * 10,
    );
  }
}
