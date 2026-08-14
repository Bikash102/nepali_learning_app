class UserProfileModel {
  const UserProfileModel({
    required this.userId,
    required this.ageGroup,
    required this.level,
    required this.completedLessons,
    required this.vocabularySize,
    required this.strengths,
    required this.weakAreas,
    required this.learningSpeed,
    required this.preferredActivities,
    this.lastUpdatedAt,
  });

  final String userId;
  final String ageGroup;
  final String level;
  final int completedLessons;
  final int vocabularySize;
  final List<String> strengths;
  final List<String> weakAreas;
  final String learningSpeed;
  final List<String> preferredActivities;
  final DateTime? lastUpdatedAt;
}
