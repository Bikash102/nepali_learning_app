class DailyMission {
  const DailyMission({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.progress,
    required this.target,
    required this.reward,
    required this.completed,
    required this.expiresAt,
    required this.type,
  });

  final String id;
  final String title;
  final String description;
  final String icon;
  final int progress;
  final int target;
  final String reward;
  final bool completed;
  final DateTime expiresAt;
  final DailyMissionType type;
}

enum DailyMissionType {
  lessonCompletion,
  xpEarned,
  quizCompleted,
  pronunciationPractice,
  reviewLesson,
  streakContinuation,
}
