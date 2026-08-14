class FestivalModel {
  const FestivalModel({
    required this.id,
    required this.title,
    required this.story,
    required this.meaning,
    required this.food,
    required this.clothing,
    required this.activities,
    required this.vocabulary,
    required this.images,
    required this.audio,
    required this.region,
  });

  final String id;
  final String title;
  final String story;
  final String meaning;
  final List<String> food;
  final List<String> clothing;
  final List<String> activities;
  final List<String> vocabulary;
  final List<String> images;
  final String audio;
  final String region;
}
