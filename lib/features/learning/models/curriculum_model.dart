class CurriculumModel {
  const CurriculumModel({
    required this.id,
    required this.title,
    required this.ageGroup,
    required this.proficiencyLevel,
    required this.domain,
    required this.skills,
    required this.learningOutcomes,
    required this.assessmentTypes,
    required this.estimatedMinutes,
    required this.prerequisites,
    required this.recommendedActivities,
    required this.certificateType,
  });

  final String id;
  final String title;
  final String ageGroup;
  final String proficiencyLevel;
  final String domain;
  final List<String> skills;
  final List<String> learningOutcomes;
  final List<String> assessmentTypes;
  final int estimatedMinutes;
  final List<String> prerequisites;
  final List<String> recommendedActivities;
  final String certificateType;
}
