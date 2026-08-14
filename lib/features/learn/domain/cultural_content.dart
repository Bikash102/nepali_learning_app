class CulturalContentItem {
  const CulturalContentItem({
    required this.id,
    required this.category,
    required this.title,
    required this.nepaliText,
    required this.audio,
    required this.image,
    required this.vocabulary,
    required this.questions,
    required this.culturalExplanation,
    required this.sourceVerification,
    required this.languageReview,
    required this.culturalReview,
    required this.ageSuitability,
    required this.region,
  });

  final String id;
  final String category;
  final String title;
  final String nepaliText;
  final String audio;
  final String image;
  final List<String> vocabulary;
  final List<String> questions;
  final String culturalExplanation;
  final String sourceVerification;
  final String languageReview;
  final String culturalReview;
  final String ageSuitability;
  final String region;
}

class CulturalContentLibrary {
  const CulturalContentLibrary({required this.items});

  final List<CulturalContentItem> items;
}
