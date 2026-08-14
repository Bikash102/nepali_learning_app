import '../domain/cultural_content.dart';

class CulturalContentService {
  const CulturalContentService();

  CulturalContentLibrary buildLibrary() {
    return const CulturalContentLibrary(items: [
      CulturalContentItem(
        id: 'dashain',
        category: 'Festivals',
        title: 'Dashain',
        nepaliText: 'दशैं Nepali festival',
        audio: 'audio/dashain.mp3',
        image: 'images/dashain.png',
        vocabulary: ['दशैं', 'परिवार', 'माता'],
        questions: ['What is Dashain?', 'Why is it important?'],
        culturalExplanation: 'Dashain is a major festival that celebrates family, blessings, and togetherness.',
        sourceVerification: 'Reviewed from community and educational sources',
        languageReview: 'Approved for Nepali and English explanation',
        culturalReview: 'Reviewed for respectful cultural context',
        ageSuitability: 'ages-5-plus',
        region: 'Nepal',
      ),
      CulturalContentItem(
        id: 'mount-everest',
        category: 'Places',
        title: 'Mount Everest',
        nepaliText: 'सगरमाथा',
        audio: 'audio/mount-everest.mp3',
        image: 'images/mount-everest.png',
        vocabulary: ['सगरमाथा', 'पहाड', 'यात्रा'],
        questions: ['What is Mount Everest?', 'Why is it special?'],
        culturalExplanation: 'Mount Everest is the highest mountain in the world and an important symbol for Nepal.',
        sourceVerification: 'Reviewed from geography and cultural references',
        languageReview: 'Approved for clear child-friendly explanation',
        culturalReview: 'Reviewed for respectful geographic context',
        ageSuitability: 'ages-6-plus',
        region: 'Himalaya',
      ),
    ]);
  }

  List<CulturalContentItem> searchLibrary(CulturalContentLibrary library, String query) {
    final normalized = query.toLowerCase();
    return library.items.where((item) {
      return item.title.toLowerCase().contains(normalized) ||
          item.category.toLowerCase().contains(normalized) ||
          item.culturalExplanation.toLowerCase().contains(normalized);
    }).toList();
  }

  String buildCultureGuideAnswer(String topic) {
    switch (topic.toLowerCase()) {
      case 'dashain':
        return 'Dashain is a joyful Nepali festival that celebrates family, blessings, and togetherness.';
      case 'tihar':
        return 'Tihar is a festival of lights and love, celebrated with lamps, sweets, and family traditions.';
      case 'mount everest':
        return 'Mount Everest is the highest mountain in the world and an important part of Nepal’s identity.';
      default:
        return 'This topic can be explored through stories, culture, and family traditions.';
    }
  }
}
