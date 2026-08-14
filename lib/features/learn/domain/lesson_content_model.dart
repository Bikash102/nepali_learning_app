class LessonContentModel {
  const LessonContentModel({
    required this.id,
    required this.title,
    required this.level,
    required this.category,
    required this.module,
    required this.items,
    required this.audioPath,
    required this.imagePath,
    required this.romanization,
    required this.exampleWord,
    required this.englishMeaning,
    required this.description,
    required this.activities,
    required this.quizData,
    required this.reward,
  });

  final String id;
  final String title;
  final String level;
  final String category;
  final String module;
  final List<String> items;
  final String audioPath;
  final String imagePath;
  final String romanization;
  final String exampleWord;
  final String englishMeaning;
  final String description;
  final List<String> activities;
  final List<String> quizData;
  final String reward;

  factory LessonContentModel.fromLesson(dynamic lesson) {
    return LessonContentModel(
      id: lesson.id as String,
      title: lesson.title as String,
      level: lesson.level as String,
      category: lesson.category as String,
      module: lesson.module as String,
      items: List<String>.from(lesson.characters as List<dynamic>? ?? const []),
      audioPath: (lesson.audioReferences as List<dynamic>).isNotEmpty ? lesson.audioReferences.first as String : '',
      imagePath: (lesson.images as List<dynamic>).isNotEmpty ? lesson.images.first as String : '',
      romanization: lesson.romanization as String,
      exampleWord: lesson.exampleWord as String,
      englishMeaning: lesson.englishMeaning as String,
      description: lesson.description as String,
      activities: List<String>.from(lesson.activities as List<dynamic>? ?? const []),
      quizData: List<String>.from(lesson.quizData as List<dynamic>? ?? const []),
      reward: lesson.reward as String,
    );
  }
}
