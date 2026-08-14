import 'lesson_activity.dart';

class CurriculumLesson {
  const CurriculumLesson({
    required this.id,
    required this.title,
    required this.stageId,
    required this.themeId,
    required this.ageGroup,
    required this.learningObjective,
    required this.vocabulary,
    required this.romanization,
    required this.englishMeaning,
    required this.images,
    required this.audio,
    required this.tracing,
    required this.speakingPractice,
    required this.miniGame,
    required this.quiz,
    required this.review,
    required this.reward,
    required this.difficulty,
    required this.activities,
    this.lessonId,
  });

  final String id;
  final String title;
  final String stageId;
  final String themeId;
  final String ageGroup;
  final String learningObjective;
  final List<String> vocabulary;
  final String romanization;
  final String englishMeaning;
  final List<String> images;
  final List<String> audio;
  final bool tracing;
  final bool speakingPractice;
  final bool miniGame;
  final bool quiz;
  final bool review;
  final String reward;
  final String difficulty;
  final List<LessonActivity> activities;
  final String? lessonId;
}
