class FoodModel {
  const FoodModel({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.story,
    required this.words,
    required this.images,
    required this.audio,
    required this.region,
  });

  final String id;
  final String name;
  final String description;
  final List<String> ingredients;
  final String story;
  final List<String> words;
  final List<String> images;
  final String audio;
  final String region;
}
