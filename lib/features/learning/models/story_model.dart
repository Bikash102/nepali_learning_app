class StoryModel {
  const StoryModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.content,
    required this.audioPath,
    required this.imagePath,
    required this.level,
    required this.vocabulary,
    required this.questions,
  });

  final String id;
  final String title;
  final String summary;
  final String content;
  final String audioPath;
  final String imagePath;
  final String level;
  final List<String> vocabulary;
  final List<String> questions;
}
