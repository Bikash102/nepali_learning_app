class LearningStreak {
  const LearningStreak({
    required this.currentStreak,
    required this.longestStreak,
    required this.lastLearningDate,
    required this.totalLearningDays,
    required this.streakStatus,
  });

  final int currentStreak;
  final int longestStreak;
  final DateTime? lastLearningDate;
  final int totalLearningDays;
  final String streakStatus;
}
