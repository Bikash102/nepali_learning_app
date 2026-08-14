class LearningWorld {
  const LearningWorld({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.objectives,
    required this.requiredLessonIds,
    required this.bossChallenge,
    required this.certificateTitle,
    required this.status,
    required this.theme,
  });

  final String id;
  final String title;
  final String subtitle;
  final String icon;
  final List<String> objectives;
  final List<String> requiredLessonIds;
  final String bossChallenge;
  final String certificateTitle;
  final LearningWorldStatus status;
  final String theme;
}

enum LearningWorldStatus {
  completed,
  current,
  unlocked,
  locked,
}
