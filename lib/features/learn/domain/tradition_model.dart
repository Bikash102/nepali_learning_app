class TraditionModel {
  const TraditionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.examples,
    required this.images,
    required this.audio,
    required this.region,
  });

  final String id;
  final String title;
  final String description;
  final List<String> examples;
  final List<String> images;
  final String audio;
  final String region;
}
