import '../domain/lesson.dart';
import '../domain/recommendation_profile.dart';
import 'adaptive_learning_service.dart';
import 'learning_path_service.dart';
import 'lesson_session_service.dart';

enum RecommendationKind {
  resumeLesson,
  nextLesson,
  reviewLesson,
  dailyPractice,
}

class NextRecommendedLessonRecommendation {
  const NextRecommendedLessonRecommendation({
    required this.kind,
    this.lesson,
    this.reason,
  });

  final RecommendationKind kind;
  final Lesson? lesson;
  final String? reason;
}

class NextRecommendedLessonService {
  const NextRecommendedLessonService({
    required this.learningPathService,
    this.adaptiveLearningService = const AdaptiveLearningService(),
  });

  final LearningPathService learningPathService;
  final AdaptiveLearningService adaptiveLearningService;

  NextRecommendedLessonRecommendation getRecommendation({
    required List<Lesson> lessons,
    required Set<String> completedLessonIds,
    required Map<String, LessonSession> sessions,
    required RecommendationProfile? profile,
  }) {
    if (profile != null) {
      return adaptiveLearningService.recommendNextLesson(
        lessons: lessons,
        profile: profile,
        sessions: sessions,
      );
    }

    final unfinishedSession = _findUnfinishedSession(sessions);

    if (unfinishedSession != null) {
      final lesson = _findLessonById(lessons, unfinishedSession.lessonId);
      return NextRecommendedLessonRecommendation(
        kind: RecommendationKind.resumeLesson,
        lesson: lesson,
        reason: 'Resume your current lesson',
      );
    }

    final nextLesson = learningPathService.getNextLesson(
      lessons: lessons,
      completedLessonIds: completedLessonIds,
    );
    if (nextLesson != null) {
      return NextRecommendedLessonRecommendation(
        kind: RecommendationKind.nextLesson,
        lesson: nextLesson,
        reason: 'Continue your learning path',
      );
    }

    final reviewLesson = lessons.isNotEmpty
        ? lessons.firstWhere(
            (lesson) => completedLessonIds.contains(lesson.id),
            orElse: () => lessons.first,
          )
        : null;
    if (reviewLesson != null && completedLessonIds.isNotEmpty) {
      return NextRecommendedLessonRecommendation(
        kind: RecommendationKind.reviewLesson,
        lesson: reviewLesson,
        reason: 'Review a lesson you already know',
      );
    }

    return const NextRecommendedLessonRecommendation(
      kind: RecommendationKind.dailyPractice,
      lesson: null,
      reason: 'Try a short daily practice',
    );
  }

  /// Returns the most recently updated in-progress session, if any.
  LessonSession? _findUnfinishedSession(Map<String, LessonSession> sessions) {
    return sessions.entries
        .where((entry) => !entry.value.completed)
        .map((entry) => entry.value)
        .fold<LessonSession?>(null, (current, session) {
          if (current == null) {
            return session;
          }

          return current.lastUpdatedAt.isAfter(session.lastUpdatedAt)
              ? current
              : session;
        });
  }

  Lesson? _findLessonById(List<Lesson> lessons, String lessonId) {
    for (final lesson in lessons) {
      if (lesson.id == lessonId) {
        return lesson;
      }
    }
    return null;
  }
}
