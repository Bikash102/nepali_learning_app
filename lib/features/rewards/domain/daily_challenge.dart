class DailyChallenge {
  const DailyChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.xpReward,
    required this.lessonId,
  });

  final String id;
  final String title;
  final String description;
  final String icon;
  final int xpReward;
  final String lessonId;
}
