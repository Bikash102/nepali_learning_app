import '../domain/content_pack.dart';

class ContentValidationIssue {
  const ContentValidationIssue({required this.code, required this.message});

  final String code;
  final String message;
}

class ContentValidator {
  List<ContentValidationIssue> validatePack(ContentPack pack) {
    final issues = <ContentValidationIssue>[];
    final ids = <String>{};

    for (final lesson in pack.lessons) {
      if (lesson.id.isEmpty) {
        issues.add(const ContentValidationIssue(code: 'invalid-lesson-id', message: 'Lesson id is empty.'));
      }
      if (ids.contains(lesson.id)) {
        issues.add(ContentValidationIssue(code: 'duplicate-lesson', message: 'Duplicate lesson id: ${lesson.id}'));
      }
      ids.add(lesson.id);

      if (lesson.audio.isEmpty) {
        issues.add(ContentValidationIssue(code: 'missing-audio', message: 'Missing audio for ${lesson.id}'));
      }
      if (lesson.illustration.isEmpty) {
        issues.add(ContentValidationIssue(code: 'missing-image', message: 'Missing illustration for ${lesson.id}'));
      }
      if (lesson.activities.isEmpty) {
        issues.add(ContentValidationIssue(code: 'empty-activities', message: 'Lesson ${lesson.id} has no activities.'));
      }

      for (final prerequisite in lesson.prerequisites) {
        if (!pack.lessons.any((entry) => entry.id == prerequisite)) {
          issues.add(ContentValidationIssue(code: 'broken-prerequisite', message: 'Broken prerequisite for ${lesson.id}: $prerequisite'));
        }
      }

      for (final activity in lesson.activities) {
        final type = activity['type']?.toString() ?? '';
        if (type.isEmpty) {
          issues.add(ContentValidationIssue(code: 'invalid-activity', message: 'Activity missing type for ${lesson.id}'));
        }
        if (type == 'multipleChoice' && ((activity['options'] as List<dynamic>?)?.isEmpty ?? true)) {
          issues.add(ContentValidationIssue(code: 'empty-quizzes', message: 'Multiple choice activity has no options for ${lesson.id}'));
        }
      }
    }

    return issues;
  }
}
