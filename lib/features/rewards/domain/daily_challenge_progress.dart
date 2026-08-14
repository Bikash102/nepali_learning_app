class DailyChallengeProgress {
  const DailyChallengeProgress({
    required this.completedChallengeIds,
    required this.streak,
    required this.lastCompletedAt,
  });

  final List<String> completedChallengeIds;
  final int streak;
  final DateTime? lastCompletedAt;
}
