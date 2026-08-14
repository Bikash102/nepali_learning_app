class LearningProgress {
  const LearningProgress({
    required this.lessonId,
    required this.completed,
    required this.streak,
    this.lastUpdatedAt,
  });

  final String lessonId;
  final bool completed;
  final int streak;
  final DateTime? lastUpdatedAt;
}
