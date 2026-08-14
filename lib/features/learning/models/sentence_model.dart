class SentenceModel {
  const SentenceModel({
    required this.id,
    required this.text,
    required this.romanization,
    required this.translation,
    required this.audioPath,
    required this.imagePath,
    required this.level,
    required this.tags,
    required this.wordOrder,
  });

  final String id;
  final String text;
  final String romanization;
  final String translation;
  final String audioPath;
  final String imagePath;
  final String level;
  final List<String> tags;
  final List<String> wordOrder;
}
