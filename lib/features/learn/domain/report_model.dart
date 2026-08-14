class ReportModel {
  const ReportModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.summary,
    required this.generatedAt,
    required this.metrics,
  });

  final String id;
  final String userId;
  final String type;
  final String summary;
  final DateTime generatedAt;
  final Map<String, dynamic> metrics;

  int get lessonsCompleted => (metrics['completedLessons'] as num?)?.toInt() ?? 0;
  int get speakingPractices => (metrics['speakingPractices'] as num?)?.toInt() ?? 0;
  int get wordsLearned => (metrics['wordsLearned'] as num?)?.toInt() ?? 0;
  String get focusArea => metrics['focusArea']?.toString() ?? '';
}
