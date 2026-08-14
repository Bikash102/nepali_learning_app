class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
    required this.requirement,
    required this.progress,
    this.unlockedDate,
    required this.status,
  });

  final String id;
  final String title;
  final String description;
  final String icon;
  final String category;
  final String requirement;
  final int progress;
  final DateTime? unlockedDate;
  final String status;
}
