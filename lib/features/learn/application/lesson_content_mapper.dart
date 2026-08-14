import '../domain/content_pack.dart';
import '../domain/lesson.dart';

class LessonContentMapper {
  static Lesson toLesson(LessonContent content) {
    return Lesson(
      id: content.id,
      title: content.title,
      description: content.englishMeaning,
      level: 'Beginner',
      estimatedMinutes: content.estimatedDuration,
      icon: content.title,
      category: content.tags.isNotEmpty ? content.tags.first : 'content',
      module: content.tags.isNotEmpty ? content.tags.first : 'content',
      difficulty: content.difficulty,
      audioReferences: content.audio.isEmpty ? const [] : [content.audio],
      images: content.illustration.isEmpty ? const [] : [content.illustration],
      activities: content.activities.map((entry) => entry['type']?.toString() ?? 'learn').toList(),
      quizData: content.activities.where((entry) => entry['type']?.toString() == 'multipleChoice').map((entry) => entry['prompt']?.toString() ?? '').where((value) => value.isNotEmpty).toList(),
      reward: '${content.xpReward} XP',
      prerequisiteLessonId: content.prerequisites.isNotEmpty ? content.prerequisites.first : null,
    );
  }
}
