class ReviewItem {
  const ReviewItem({
    required this.id,
    required this.lessonId,
    required this.reason,
    required this.priority,
    required this.nextReviewAt,
    required this.kind,
  });

  final String id;
  final String lessonId;
  final String reason;
  final int priority;
  final DateTime nextReviewAt;
  final String kind;
}
