class HistoryModel {
  const HistoryModel({
    required this.id,
    required this.title,
    required this.summary,
    required this.period,
    required this.significance,
    required this.images,
    required this.audio,
    required this.references,
  });

  final String id;
  final String title;
  final String summary;
  final String period;
  final String significance;
  final List<String> images;
  final String audio;
  final List<String> references;
}
