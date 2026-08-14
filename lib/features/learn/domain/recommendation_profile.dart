class RecommendationProfile {
  const RecommendationProfile({
    required this.completedLessonIds,
    required this.quizAccuracyByLesson,
    required this.practiceFrequencyByLesson,
    required this.pronunciationPracticeCountByLesson,
    required this.timeSpentByLesson,
    required this.currentStreak,
    required this.reviewHistory,
    required this.lastCompletedLessonId,
    required this.lastActivityAt,
  });

  final Set<String> completedLessonIds;
  final Map<String, double> quizAccuracyByLesson;
  final Map<String, int> practiceFrequencyByLesson;
  final Map<String, int> pronunciationPracticeCountByLesson;
  final Map<String, int> timeSpentByLesson;
  final int currentStreak;
  final List<String> reviewHistory;
  final String? lastCompletedLessonId;
  final DateTime? lastActivityAt;
}
