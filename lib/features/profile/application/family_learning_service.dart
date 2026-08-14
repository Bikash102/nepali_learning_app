import '../../learn/application/progress_use_case.dart';
import '../../rewards/application/achievement_service.dart';
import '../../rewards/application/streak_service.dart';
import '../domain/family_learning_summary.dart';

class FamilyLearningService {
  FamilyLearningService({
    ProgressUseCase? progressUseCase,
    AchievementService? achievementService,
    StreakService? streakService,
  })  : _progressUseCase = progressUseCase ?? ProgressUseCase(),
        _achievementService = achievementService ?? AchievementService(),
        _streakService = streakService ?? StreakService();

  final ProgressUseCase _progressUseCase;
  final AchievementService _achievementService;
  final StreakService _streakService;

  Future<FamilyLearningSummary> buildSummary() async {
    final progressItems = await _progressUseCase.getAllProgress();
    final completedCount = progressItems.where((item) => item.completed).length;
    final achievements = await _achievementService.refreshFromProgress();
    final streak = await _streakService.getCurrentStreak();

    return FamilyLearningSummary(
      weeklyWordsLearned: completedCount * 3,
      weeklyLessonsCompleted: completedCount,
      pronunciationPractices: completedCount.clamp(0, 5),
      xpEarned: completedCount * 20 + streak.currentStreak * 5,
      currentLevel: completedCount >= 3 ? 'Level 2' : 'Level 1',
      achievementsUnlocked: achievements.where((item) => item.status == 'unlocked').length,
      storiesCompleted: completedCount > 1 ? 1 : 0,
      speakingPracticeCount: completedCount.clamp(0, 5),
    );
  }
}
