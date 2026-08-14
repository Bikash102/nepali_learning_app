import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learning/services/reading_service.dart';

void main() {
  test('ReadingService provides sentence and story content for interaction screens', () {
    final service = ReadingService();
    final sentence = service.getSentencesForLevel('level-1').first;
    final stories = service.getStories();

    expect(sentence.text, contains('किताब'));
    expect(stories, isNotEmpty);
  });
}
