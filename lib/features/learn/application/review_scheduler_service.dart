import '../domain/review_item.dart';

class ReviewSchedulerService {
  const ReviewSchedulerService();

  List<ReviewItem> buildReviewQueue({
    required Set<String> completedLessonIds,
    required Map<String, double> quizAccuracyByLesson,
    required Map<String, int> pronunciationPracticeCountByLesson,
    required List<String> weakVocabulary,
  }) {
    final items = <ReviewItem>[];

    for (final lessonId in completedLessonIds) {
      final accuracy = quizAccuracyByLesson[lessonId] ?? 1.0;
      final pronunciationCount = pronunciationPracticeCountByLesson[lessonId] ?? 0;

      if (accuracy < 0.7) {
        items.add(
          ReviewItem(
            id: '$lessonId-review',
            lessonId: lessonId,
            reason: 'Needs a quick revisit for weak quiz performance.',
            priority: 3,
            nextReviewAt: DateTime.now().add(const Duration(days: 1)),
            kind: 'quiz',
          ),
        );
      }

      if (pronunciationCount < 2) {
        items.add(
          ReviewItem(
            id: '$lessonId-pronunciation',
            lessonId: lessonId,
            reason: 'Practice pronunciation to build confidence.',
            priority: 2,
            nextReviewAt: DateTime.now().add(const Duration(days: 2)),
            kind: 'pronunciation',
          ),
        );
      }
    }

    for (final word in weakVocabulary) {
      items.add(
        ReviewItem(
          id: '$word-vocab',
          lessonId: 'word-review',
          reason: 'Review this vocabulary word with spaced repetition.',
          priority: 1,
          nextReviewAt: DateTime.now().add(const Duration(days: 3)),
          kind: 'vocabulary',
        ),
      );
    }

    return items;
  }
}
