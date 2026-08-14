import '../domain/learning_activity.dart';

abstract class ActivityRepositoryContract {
  List<LearningActivity> getActivitiesForLesson(String lessonId);
}

class ActivityRepository implements ActivityRepositoryContract {
  @override
  List<LearningActivity> getActivitiesForLesson(String lessonId) {
    final activitiesByLesson = <String, List<LearningActivity>>{
      'alphabet-adventure': const [
        LearningActivity(
          id: 'observe',
          title: 'Observe',
          description: 'Look closely at the letter and its shape.',
          stage: 'Observe',
          icon: '👀',
        ),
        LearningActivity(
          id: 'listen',
          title: 'Listen',
          description: 'Hear the pronunciation with a gentle guide.',
          stage: 'Listen',
          icon: '🎧',
        ),
        LearningActivity(
          id: 'practice',
          title: 'Practice',
          description: 'Try tracing the letter with your finger.',
          stage: 'Practice',
          icon: '✍️',
        ),
      ],
      'sound-and-voice': const [
        LearningActivity(
          id: 'listen',
          title: 'Listen',
          description: 'Hear the sound slowly and clearly.',
          stage: 'Listen',
          icon: '🎧',
        ),
        LearningActivity(
          id: 'practice',
          title: 'Practice',
          description: 'Repeat the sound in a calm rhythm.',
          stage: 'Practice',
          icon: '🗣️',
        ),
      ],
    };

    return activitiesByLesson[lessonId] ?? const [];
  }
}
