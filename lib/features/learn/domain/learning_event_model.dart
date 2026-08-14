class LearningEventModel {
  const LearningEventModel({
    required this.eventType,
    required this.lessonId,
    required this.timestamp,
    this.metadata = const {},
  });

  final String eventType;
  final String lessonId;
  final DateTime timestamp;
  final Map<String, dynamic> metadata;
}
