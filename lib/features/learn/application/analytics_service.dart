import '../data/progress_repository.dart';
import '../domain/learning_event_model.dart';
import '../domain/learning_progress.dart';
import '../domain/user_profile_model.dart';

class AnalyticsService {
  AnalyticsService({ProgressRepositoryContract? repository})
    : _repository = repository ?? SharedPreferencesProgressRepository();

  final ProgressRepositoryContract _repository;

  Future<void> recordEvent(LearningEventModel event) async {
    final existingProgress = await _repository.getProgress(event.lessonId);
    final updatedProgress = LearningProgress(
      lessonId: event.lessonId,
      completed: existingProgress?.completed ?? false,
      streak: existingProgress?.streak ?? 0,
      lastUpdatedAt: event.timestamp,
    );
    await _repository.saveProgress(updatedProgress);
  }

  Future<UserProfileModel> buildUserProfile(String userId) async {
    final progressItems = await _repository.getAllProgress();
    final completedLessons = progressItems.where((item) => item.completed).length;

    return UserProfileModel(
      userId: userId,
      ageGroup: 'child',
      level: completedLessons >= 3 ? 'beginner' : 'starter',
      completedLessons: completedLessons,
      vocabularySize: completedLessons * 4,
      strengths: const ['listening', 'repetition'],
      weakAreas: const ['pronunciation'],
      learningSpeed: completedLessons >= 3 ? 'steady' : 'gentle',
      preferredActivities: const ['listen', 'quiz', 'trace'],
      lastUpdatedAt: DateTime.now(),
    );
  }
}
