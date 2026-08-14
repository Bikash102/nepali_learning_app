import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/presentation/nepali_alphabet_world_screen.dart';
import 'package:nepali_learning_app/features/learn/presentation/interactive_learning_path_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('overview steps lead into the existing Swar and Vyanjan decks', (tester) async {
    tester.view.physicalSize = const Size(900, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(home: NepaliAlphabetWorldScreen()),
    );

    await tester.tap(find.text('स्वर Flashcards'));
    await tester.pumpAndSettle();

    expect(find.text('स्वर Overview'), findsOneWidget);
    expect(tester.getTopLeft(find.text('अ')).dy, tester.getTopLeft(find.text('उ')).dy);
    expect(tester.getTopLeft(find.text('ऊ')).dy, greaterThan(tester.getTopLeft(find.text('अ')).dy));

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.byType(AlphabetFlashcardBoardScreen), findsOneWidget);
    expect(find.text('Card 1 of 13'), findsOneWidget);
    expect(find.text('अ'), findsWidgets);

    for (var index = 1; index < 13; index++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Card 13 of 13'), findsOneWidget);
    expect(find.text('अः'), findsWidgets);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start Vyanjan'));
    await tester.pumpAndSettle();

    expect(find.text('व्यञ्जन Overview'), findsOneWidget);
    expect(tester.getTopLeft(find.text('क')).dy, tester.getTopLeft(find.text('ङ')).dy);
    expect(tester.getTopLeft(find.text('च')).dy, greaterThan(tester.getTopLeft(find.text('क')).dy));

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.byType(AlphabetFlashcardBoardScreen), findsOneWidget);
    expect(find.text('Card 1 of 36'), findsOneWidget);
    expect(find.text('क'), findsWidgets);

    for (var index = 1; index < 36; index++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    expect(find.text('Card 36 of 36'), findsOneWidget);
    expect(find.text('ज्ञ'), findsWidgets);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('मात्रा / अक्षर जोड्ने Overview'), findsNothing);
    expect(find.text('Completed'), findsNWidgets(2));
  });

  testWidgets('Swar overview wraps to three columns on narrow screens', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(home: NepaliAlphabetWorldScreen()),
    );

    await tester.tap(find.text('स्वर Flashcards'));
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(find.text('अ')).dy, tester.getTopLeft(find.text('इ')).dy);
    expect(tester.getTopLeft(find.text('ई')).dy, greaterThan(tester.getTopLeft(find.text('अ')).dy));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Vyanjan overview keeps five letters on the first Chrome row', (tester) async {
    tester.view.physicalSize = const Size(546, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const characters = <String>[
      'क', 'ख', 'ग', 'घ', 'ङ',
      'च', 'छ', 'ज', 'झ', 'ञ',
      'ट', 'ठ', 'ड', 'ढ', 'ण',
      'त', 'थ', 'द', 'ध', 'न',
      'प', 'फ', 'ब', 'भ', 'म',
      'य', 'र', 'ल', 'व', 'श',
      'ष', 'स', 'ह', 'क्ष', 'त्र',
      'ज्ञ',
    ];
    final cards = characters
        .map(
          (character) => AlphabetCardData(
            character: character,
            teachingLine: '',
            exampleWord: '',
            exampleWordLine: '',
            educationalNote: '',
            illustrationEmoji: '',
            illustrationHint: '',
            audioPath: '',
            startColor: Colors.teal,
            endColor: Colors.green,
          ),
        )
        .toList();

    await tester.pumpWidget(
      MaterialApp(
        home: AlphabetOverviewScreen(
          overviewTitle: 'व्यञ्जन Overview',
          deckTitle: 'Vyanjan Flashcards',
          deckSubtitle: '',
          cards: cards,
        ),
      ),
    );

    final firstRowTop = tester.getTopLeft(find.text('क')).dy;
    for (final character in const ['ख', 'ग', 'घ', 'ङ']) {
      expect(tester.getTopLeft(find.text(character)).dy, firstRowTop);
    }
    expect(tester.getTopLeft(find.text('च')).dy, greaterThan(firstRowTop));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Matra overview opens exact Unicode cards and follows Next order', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const kaCombinations = <String>[
      'क', 'का', 'कि', 'की', 'कु', 'कू', 'के', 'कै', 'को', 'कौ', 'कं', 'कः',
    ];

    await tester.pumpWidget(
      const MaterialApp(home: MatraOverviewScreen()),
    );

    final firstRowTop = tester.getTopLeft(find.text('क')).dy;
    for (final combination in kaCombinations.skip(1)) {
      expect(tester.getTopLeft(find.text(combination)).dy, firstRowTop);
    }

    for (final combination in kaCombinations) {
      await tester.tap(find.text(combination));
      await tester.pumpAndSettle();

      expect(find.byKey(ValueKey('matra-card-$combination')), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pageBack();
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('क'));
    await tester.pumpAndSettle();
    for (var index = 1; index < kaCombinations.length; index++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(
        find.byKey(ValueKey('matra-card-${kaCombinations[index]}')),
        findsOneWidget,
      );
    }
  });

  testWidgets('Matra overview adapts without crowding on mobile', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(home: MatraOverviewScreen()),
    );

    expect(tester.getTopLeft(find.text('क')).dy, tester.getTopLeft(find.text('कि')).dy);
    expect(tester.getTopLeft(find.text('की')).dy, greaterThan(tester.getTopLeft(find.text('क')).dy));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Matra stage follows basic learning in Interactive Learning Path', (tester) async {
    tester.view.physicalSize = const Size(900, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var matraOpened = false;
    SharedPreferences.setMockInitialValues(const {});
    await tester.pumpWidget(
      MaterialApp(
        home: InteractiveLearningPathScreen(
          onOpenMatra: () async {
            matraOpened = true;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('मात्रा / अक्षर जोड्ने Overview'),
      600,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('मात्रा / अक्षर जोड्ने Overview'));
    expect(matraOpened, isFalse);

    SharedPreferences.setMockInitialValues({
      'learning_progress': jsonEncode({
        'entries': [
          {
            'lessonId': 'vocabulary-food',
            'completed': true,
            'streak': 1,
            'lastUpdatedAt': DateTime(2026).toIso8601String(),
          },
        ],
      }),
    });
    await tester.pumpWidget(
      MaterialApp(
        home: InteractiveLearningPathScreen(
          key: const ValueKey('unlocked-path'),
          onOpenMatra: () async {
            matraOpened = true;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('मात्रा / अक्षर जोड्ने Overview'),
      600,
      scrollable: find.byType(Scrollable).last,
    );

    final foodTop = tester.getTopLeft(find.text('Food')).dy;
    final matraTop = tester.getTopLeft(find.text('मात्रा / अक्षर जोड्ने Overview')).dy;
    final checkpointTop = tester.getTopLeft(find.text('Checkpoint')).dy;
    expect(matraTop, greaterThan(foodTop));
    expect(matraTop, lessThan(checkpointTop));

    await tester.tap(find.text('मात्रा / अक्षर जोड्ने Overview'));
    await tester.pump();
    expect(matraOpened, isTrue);
  });
}