import '../domain/lesson.dart';

class LearningPathService {
  const LearningPathService();

  bool isLessonUnlocked(Lesson lesson, Set<String> completedLessonIds) {
    final prerequisite = lesson.prerequisiteLessonId;
    if (prerequisite == null || prerequisite.isEmpty) {
      return true;
    }

    return completedLessonIds.contains(prerequisite);
  }

  Lesson? getNextLesson({
    required List<Lesson> lessons,
    required Set<String> completedLessonIds,
  }) {
    for (final lesson in lessons) {
      if (!completedLessonIds.contains(lesson.id) &&
          isLessonUnlocked(lesson, completedLessonIds)) {
        return lesson;
      }
    }

    return null;
  }
}
