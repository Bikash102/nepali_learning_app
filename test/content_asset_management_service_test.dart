import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/content_asset_management_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ContentAssetManagementService', () {
    test('loads vowel lesson items from the asset manifest', () async {
      final service = ContentAssetManagementService();

      final items = await service.loadItems(assetPath: 'assets/content/vowels.json');

      expect(items, isNotEmpty);
      expect(items.first.id, 'nepali_a_001');
      expect(items.first.character, 'अ');
      expect(items.first.word, 'अनार');
      expect(items.first.audio, 'assets/audio/nepali/a/anar.mp3');
    });

    test('marks incomplete lesson items when required fields are missing', () {
      final service = ContentAssetManagementService();
      final incompleteItem = const UniversalLessonItem(
        id: 'nepali_a_002',
        category: 'vowels',
        level: 'beginner',
        character: 'आ',
        pronunciation: 'आ',
        word: '',
        meaning: 'Long vowel sound',
        image: '',
        audio: '',
        animationType: 'celebration',
        exampleSentence: 'आमा आउनुभयो।',
        difficulty: 'beginner',
        order: 2,
        completionStatus: false,
      );

      final missingFields = service.missingRequiredFields(incompleteItem);

      expect(missingFields, contains('word'));
      expect(missingFields, contains('image'));
      expect(missingFields, contains('audio'));
    });
  });
}
