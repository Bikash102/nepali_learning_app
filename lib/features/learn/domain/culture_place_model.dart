class CulturePlaceModel {
  const CulturePlaceModel({
    required this.id,
    required this.name,
    required this.region,
    required this.description,
    required this.location,
    required this.images,
    required this.audio,
    required this.languages,
    required this.references,
    required this.category,
    this.history = '',
    this.importance = '',
  });

  final String id;
  final String name;
  final String region;
  final String description;
  final String location;
  final List<String> images;
  final String audio;
  final List<String> languages;
  final List<String> references;
  final String category;
  final String history;
  final String importance;
}
