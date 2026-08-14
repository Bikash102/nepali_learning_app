class CurriculumStage {
  const CurriculumStage({
    required this.id,
    required this.title,
    required this.description,
    required this.order,
    required this.minAge,
    required this.maxAge,
    required this.themes,
  });

  final String id;
  final String title;
  final String description;
  final int order;
  final int minAge;
  final int maxAge;
  final List<CurriculumTheme> themes;
}

class CurriculumTheme {
  const CurriculumTheme({
    required this.id,
    required this.title,
    required this.description,
    required this.lessonCount,
    required this.ageGroup,
  });

  final String id;
  final String title;
  final String description;
  final int lessonCount;
  final String ageGroup;
}
