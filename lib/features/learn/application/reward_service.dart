class RewardService {
  const RewardService();

  Map<String, int> calculateDailyGoalProgress({required int completedGames, required int dailyGoal}) {
    final progress = (completedGames / dailyGoal).clamp(0.0, 1.0);
    return {
      'completedGames': completedGames,
      'dailyGoal': dailyGoal,
      'progress': (progress * 100).round(),
    };
  }

  List<String> buildRewardSummary({required int xp, required int stars, required int coins}) {
    return [
      '$xp XP',
      '$stars stars',
      '$coins coins',
    ];
  }
}
