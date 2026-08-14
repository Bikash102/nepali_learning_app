import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';
import 'package:nepali_learning_app/features/learn/presentation/lesson_flow/flashcard_widget.dart';

void main() {
  group('Alphabet learning engine', () {
    test('exposes the full vowel and consonant alphabet set through lessons', () {
      final repository = ContentRepository();

      final vowelRu = repository.getLessonById('vowel-ru');
      final consonantKa = repository.getLessonById('consonant-ka');

      expect(vowelRu, isNotNull);
      expect(vowelRu!.romanization, 'ru');
      expect(vowelRu.exampleWord, 'ऋतु');
      expect(vowelRu.englishMeaning, 'A sacred or long vowel sound');

      expect(consonantKa, isNotNull);
      expect(consonantKa!.romanization, 'ka');
      expect(consonantKa.exampleWord, 'कथा');
      expect(consonantKa.englishMeaning, 'A gentle consonant sound');
    });

    testWidgets('renders a flashcard with roman pronunciation and meaning', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlashCardWidget(
              character: 'क',
              romanization: 'ka',
              meaning: 'A gentle consonant sound',
              exampleWord: 'कथा',
              onAudioPlay: () {},
            ),
          ),
        ),
      );

      expect(find.text('क'), findsOneWidget);
      expect(find.text('ka'), findsOneWidget);
      expect(find.text('A gentle consonant sound'), findsOneWidget);
    });
  });
}
