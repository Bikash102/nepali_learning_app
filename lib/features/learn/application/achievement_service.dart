class AchievementService {
  const AchievementService();

  List<String> unlockAchievements({required int stars, required int streak, required bool completedDailyGoal}) {
    final achievements = <String>[];
    if (stars >= 5) {
      achievements.add('star-collector');
    }
    if (streak >= 3) {
      achievements.add('streak-builder');
    }
    if (completedDailyGoal) {
      achievements.add('daily-hero');
    }
    return achievements;
  }
}
