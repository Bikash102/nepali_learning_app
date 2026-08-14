class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.estimatedMinutes,
    required this.icon,
    required this.category,
    this.module = 'Beginner',
    this.difficulty = 'beginner',
    this.characters = const [],
    this.words = const [],
    this.audioReferences = const [],
    this.images = const [],
    this.activities = const [],
    this.quizData = const [],
    this.reward = '10 XP • 1 star',
    this.prerequisiteLessonId,
    this.romanization = '',
    this.exampleWord = '',
    this.englishMeaning = '',
    this.syllableBreakdown = const [],
    this.exampleSentence = '',
    this.exampleSentenceRomanization = '',
  });

  final String id;
  final String title;
  final String description;
  final String level;
  final int estimatedMinutes;
  final String icon;
  final String category;
  final String module;
  final String difficulty;
  final List<String> characters;
  final List<String> words;
  final List<String> audioReferences;
  final List<String> images;
  final List<String> activities;
  final List<String> quizData;
  final String reward;
  final String? prerequisiteLessonId;
  final String romanization;
  final String exampleWord;
  final String englishMeaning;
  final List<String> syllableBreakdown;
  final String exampleSentence;
  final String exampleSentenceRomanization;
}
