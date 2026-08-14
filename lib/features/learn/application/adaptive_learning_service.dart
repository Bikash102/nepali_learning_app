import '../domain/lesson.dart';
import '../domain/recommendation_profile.dart';
import 'learning_path_service.dart';
import 'lesson_session_service.dart';
import 'next_recommended_lesson_service.dart';

class AdaptiveLearningService {
  const AdaptiveLearningService({
    this.learningPathService = const LearningPathService(),
  });

  final LearningPathService learningPathService;

  NextRecommendedLessonRecommendation recommendNextLesson({
    required List<Lesson> lessons,
    required RecommendationProfile profile,
    required Map<String, LessonSession> sessions,
  }) {
    final unfinishedSession = _findUnfinishedSession(sessions);
    if (unfinishedSession != null) {
      final lesson = _findLessonById(lessons, unfinishedSession.lessonId);
      return NextRecommendedLessonRecommendation(
        kind: RecommendationKind.resumeLesson,
        lesson: lesson,
        reason: 'Resume the lesson you started so it stays fresh.',
      );
    }

    final weakLesson = _findWeakLesson(lessons: lessons, profile: profile);
    if (weakLesson != null) {
      return NextRecommendedLessonRecommendation(
        kind: RecommendationKind.reviewLesson,
        lesson: weakLesson,
        reason: 'Review this lesson because it needs a little more practice.',
      );
    }

    final nextLesson = learningPathService.getNextLesson(
      lessons: lessons,
      completedLessonIds: profile.completedLessonIds,
    );
    if (nextLesson != null) {
      return NextRecommendedLessonRecommendation(
        kind: RecommendationKind.nextLesson,
        lesson: nextLesson,
        reason: 'Continue the path with the next unlocked lesson.',
      );
    }

    final dailyPracticeLesson = _findDailyPracticeLesson(lessons: lessons, profile: profile);
    if (dailyPracticeLesson != null) {
      return NextRecommendedLessonRecommendation(
        kind: RecommendationKind.dailyPractice,
        lesson: dailyPracticeLesson,
        reason: 'Keep the streak alive with a quick daily practice.',
      );
    }

    return const NextRecommendedLessonRecommendation(
      kind: RecommendationKind.dailyPractice,
      lesson: null,
      reason: 'Try a short daily practice and celebrate your progress.',
    );
  }

  Lesson? _findWeakLesson({
    required List<Lesson> lessons,
    required RecommendationProfile profile,
  }) {
    final candidates = lessons.where((lesson) => profile.completedLessonIds.contains(lesson.id));

    Lesson? weakestLesson;
    double weakestScore = double.negativeInfinity;

    for (final lesson in candidates) {
      final accuracy = profile.quizAccuracyByLesson[lesson.id] ?? 1.0;
      final practiceFrequency = profile.practiceFrequencyByLesson[lesson.id] ?? 0;
      final pronunciationCount = profile.pronunciationPracticeCountByLesson[lesson.id] ?? 0;
      final timeSpent = profile.timeSpentByLesson[lesson.id] ?? 0;
      final reviewCount = profile.reviewHistory.where((lessonId) => lessonId == lesson.id).length;
      final recencyPenalty = _isInactiveForTooLong(profile) ? 0.1 : 0.0;

      final score = (accuracy < 0.7 ? 0.45 : 0.0) +
          (practiceFrequency < 2 ? 0.2 : 0.0) +
          (pronunciationCount < 2 ? 0.15 : 0.0) +
          (timeSpent < 6 ? 0.1 : 0.0) +
          (reviewCount > 0 ? 0.05 : 0.0) +
          recencyPenalty;

      if (score > weakestScore) {
        weakestLesson = lesson;
        weakestScore = score;
      }
    }

    if (weakestLesson == null) {
      return null;
    }

    final accuracy = profile.quizAccuracyByLesson[weakestLesson.id] ?? 1.0;
    final hasRepeatedRetries = profile.practiceFrequencyByLesson[weakestLesson.id] != null &&
        profile.practiceFrequencyByLesson[weakestLesson.id]! > 3;
    final needsReview = accuracy < 0.7 || hasRepeatedRetries || _isInactiveForTooLong(profile);

    return needsReview ? weakestLesson : null;
  }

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

  Lesson? _findDailyPracticeLesson({
    required List<Lesson> lessons,
    required RecommendationProfile profile,
  }) {
    if (profile.currentStreak <= 0) {
      return lessons.isNotEmpty ? lessons.first : null;
    }

    return lessons.where((lesson) => !profile.completedLessonIds.contains(lesson.id)).firstOrNull;
  }

  bool _isInactiveForTooLong(RecommendationProfile profile) {
    if (profile.lastActivityAt == null) {
      return false;
    }

    return DateTime.now().difference(profile.lastActivityAt!).inDays >= 2;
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

extension _IterableExtensions<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
