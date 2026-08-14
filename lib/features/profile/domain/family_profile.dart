class FamilyProfile {
  const FamilyProfile({
    required this.id,
    required this.parentName,
    required this.childName,
    required this.childLevel,
    required this.role,
    required this.createdAt,
    required this.showPrivateInsights,
    required this.allowPracticeReminders,
  });

  final String id;
  final String parentName;
  final String childName;
  final String childLevel;
  final String role;
  final DateTime createdAt;
  final bool showPrivateInsights;
  final bool allowPracticeReminders;
}
