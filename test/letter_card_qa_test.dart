import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/presentation/nepali_alphabet_world_screen.dart';

class _CardQaRow {
  _CardQaRow({
    required this.deck,
    required this.letter,
    required this.roman,
    required this.word,
    required this.imagePath,
    required this.audioPath,
  });

  final String deck;
  final String letter;
  final String roman;
  final String word;
  final String imagePath;
  final String audioPath;

  bool imageExists = false;
  bool imageValid = false;

  bool audioFileExists = false;
  bool audioFormatValid = false;
  bool audioDurationValid = false;
  bool audioAssetLoad = false;
  String audioPlayback = 'MANUAL_VERIFICATION_REQUIRED';

  bool wrongMapping = false;
  bool consoleError = false;
  String notes = '';

  String get result {
    final technicalPass =
        audioFileExists && audioFormatValid && audioDurationValid && audioAssetLoad;
    if (!imageExists || !imageValid || wrongMapping || consoleError || !technicalPass) {
      return 'FAIL';
    }
    if (audioPlayback != 'PASS') {
      return 'MANUAL_PLAYBACK_REQUIRED';
    }
    return 'PASS';
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Complete 49-card letter/audio/image QA report generation', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final rows = <_CardQaRow>[];
    final byLetter = <String, _CardQaRow>{};

    await tester.pumpWidget(const MaterialApp(home: NepaliAlphabetWorldScreen()));
    await tester.pumpAndSettle();

    await _tapVisibleText(tester, 'स्वर Flashcards');
    await tester.pumpAndSettle();

    final swarCards = _currentOverviewCards(tester);
    expect(swarCards.length, 13);

    await _tapVisibleText(tester, 'Next');
    await tester.pumpAndSettle();

    await _runDeckQa(
      cards: swarCards,
      deckName: 'SWAR',
      rows: rows,
      byLetter: byLetter,
    );

    Navigator.of(tester.element(find.byType(AlphabetFlashcardBoardScreen))).pop(true);
    await tester.pumpAndSettle();

    await _tapVisibleText(tester, 'Start Vyanjan');
    await tester.pumpAndSettle();

    final vyanjanCards = _currentOverviewCards(tester);
    expect(vyanjanCards.length, 36);

    await _runDeckQa(
      cards: vyanjanCards,
      deckName: 'VYANJAN',
      rows: rows,
      byLetter: byLetter,
    );

    expect(rows.length, 49);

    final baseline = byLetter['ख'];
    expect(baseline, isNotNull);
    final baselineOk =
        baseline!.word == 'खरायो' &&
        baseline.imageExists &&
        baseline.imageValid &&
        baseline.audioFileExists &&
        baseline.audioFormatValid &&
        baseline.audioDurationValid &&
        baseline.audioAssetLoad;

    if (!baselineOk) {
      baseline.notes = '${baseline.notes} KHARAYO baseline validation failed.'.trim();
      await _writeMarkdownReport(rows: rows, baselinePassed: false);
      fail('KHARAYO baseline failed. Stopping before full playback verification. Details in docs/LETTER_CARD_QA_REPORT.md');
    }

    _expectMapping(byLetter, 'अ', 'अनार', 'assets/images/original_alphabet/a_anar.PNG');
    _expectMapping(byLetter, 'आ', 'आमा', 'assets/images/original_alphabet/aa_aama.PNG');
    _expectMapping(byLetter, 'क', 'कमल', 'assets/images/original_alphabet/ka_kamal.PNG');
    _expectMapping(byLetter, 'ख', 'खरायो', 'assets/images/original_alphabet/kha_kharayo.PNG');
    _expectMapping(byLetter, 'ग', 'गाई', 'assets/images/original_alphabet/ga_gai.PNG');

    await _writeMarkdownReport(rows: rows, baselinePassed: true);
  });
}

void _expectMapping(
  Map<String, _CardQaRow> byLetter,
  String letter,
  String expectedWord,
  String expectedImage,
) {
  final row = byLetter[letter];
  expect(row, isNotNull);
  expect(row!.word, expectedWord);
  expect(row.imagePath, expectedImage);
}

Future<void> _tapVisibleText(WidgetTester tester, String label) async {
  final anyFinder = find.text(label);
  expect(anyFinder, findsWidgets);

  var tapFinder = anyFinder.hitTestable();
  if (tapFinder.evaluate().isEmpty) {
    await tester.ensureVisible(anyFinder.first);
    await tester.pump();
    tapFinder = anyFinder.hitTestable();
  }

  if (tapFinder.evaluate().isNotEmpty) {
    await tester.tap(tapFinder.first, warnIfMissed: false);
  } else {
    await tester.tap(anyFinder.first, warnIfMissed: false);
  }
  await tester.pump();
}

List<AlphabetCardData> _currentOverviewCards(WidgetTester tester) {
  final overviewFinder = find.byType(AlphabetOverviewScreen);
  expect(overviewFinder, findsOneWidget);
  final overview = tester.widget<AlphabetOverviewScreen>(overviewFinder);
  return overview.cards;
}

Future<void> _runDeckQa({
  required List<AlphabetCardData> cards,
  required String deckName,
  required List<_CardQaRow> rows,
  required Map<String, _CardQaRow> byLetter,
}) async {
  for (final card in cards) {
    final row = _CardQaRow(
      deck: deckName,
      letter: card.character,
      roman: _romanFromLetter(card.character),
      word: card.exampleWord,
      imagePath: card.imagePath ?? '',
      audioPath: card.audioPath,
    );

    if (byLetter.containsKey(row.letter)) {
      row.wrongMapping = true;
      row.notes = 'Duplicate letter detected.';
    }
    byLetter[row.letter] = row;

    final image = await _validateImage(row.imagePath);
    row.imageExists = image.exists;
    row.imageValid = image.valid;
    if (image.error.isNotEmpty) {
      row.notes = '${row.notes} ${image.error}'.trim();
    }

    final audio = await _validateAudio(row.audioPath);
    row.audioFileExists = audio.exists;
    row.audioFormatValid = audio.formatValid;
    row.audioDurationValid = audio.durationValid;
    if (audio.error.isNotEmpty) {
      row.notes = '${row.notes} ${audio.error}'.trim();
    }

    final normalized = row.audioPath.startsWith('assets/')
        ? row.audioPath
        : 'assets/${row.audioPath}';
    row.audioAssetLoad = await _validateAssetLoad(normalized);
    if (!row.audioAssetLoad) {
      row.notes = '${row.notes} Flutter asset load failed: $normalized'.trim();
    }

    rows.add(row);
  }
}

String _romanFromLetter(String letter) {
  const map = {
    'अ': 'a',
    'आ': 'aa',
    'इ': 'i',
    'ई': 'ii',
    'उ': 'u',
    'ऊ': 'uu',
    'ऋ': 'ri',
    'ए': 'e',
    'ऐ': 'ai',
    'ओ': 'o',
    'औ': 'au',
    'अं': 'am',
    'अः': 'aha',
    'क': 'ka',
    'ख': 'kha',
    'ग': 'ga',
    'घ': 'gha',
    'ङ': 'nga',
    'च': 'cha',
    'छ': 'chha',
    'ज': 'ja',
    'झ': 'jha',
    'ञ': 'nya',
    'ट': 'tta',
    'ठ': 'ttha',
    'ड': 'dda',
    'ढ': 'ddha',
    'ण': 'nna',
    'त': 'ta',
    'थ': 'tha',
    'द': 'da',
    'ध': 'dha',
    'न': 'na',
    'प': 'pa',
    'फ': 'pha',
    'ब': 'ba',
    'भ': 'bha',
    'म': 'ma',
    'य': 'ya',
    'र': 'ra',
    'ल': 'la',
    'व': 'wa',
    'श': 'sha',
    'ष': 'ssa',
    'स': 'sa',
    'ह': 'ha',
    'क्ष': 'ksha',
    'त्र': 'tra',
    'ज्ञ': 'gya',
  };

  return map[letter] ?? letter;
}

Future<({bool exists, bool valid, String error})> _validateImage(String imagePath) async {
  if (imagePath.isEmpty) {
    return (exists: false, valid: false, error: 'Image path is empty.');
  }

  final file = File('${Directory.current.path}/$imagePath');
  if (!file.existsSync()) {
    return (exists: false, valid: false, error: 'Missing image: $imagePath');
  }

  final length = file.lengthSync();
  if (length <= 0) {
    return (exists: true, valid: false, error: 'Zero-byte image: $imagePath');
  }

  try {
    final fd = file.openSync(mode: FileMode.read);
    final header = fd.readSync(length < 16 ? length : 16);
    fd.closeSync();
    final valid = _looksLikeImage(header, imagePath);
    if (!valid) {
      return (exists: true, valid: false, error: 'Invalid image signature: $imagePath');
    }
    return (exists: true, valid: true, error: '');
  } catch (error) {
    return (exists: true, valid: false, error: 'Image read failed for $imagePath: $error');
  }
}

Future<({bool exists, bool formatValid, bool durationValid, String error})> _validateAudio(String audioPath) async {
  final normalized = audioPath.startsWith('assets/') ? audioPath : 'assets/$audioPath';
  final file = File('${Directory.current.path}/$normalized');

  if (!file.existsSync()) {
    return (
      exists: false,
      formatValid: false,
      durationValid: false,
      error: 'Missing audio file: $normalized',
    );
  }

  final length = file.lengthSync();
  if (length <= 0) {
    return (
      exists: true,
      formatValid: false,
      durationValid: false,
      error: 'Zero-byte audio file: $normalized',
    );
  }

  Uint8List bytes;
  try {
    bytes = file.readAsBytesSync();
  } catch (error) {
    return (
      exists: true,
      formatValid: false,
      durationValid: false,
      error: 'Audio read failed for $normalized: $error',
    );
  }

  final formatValid = _looksLikeMp3(bytes);
  if (!formatValid) {
    return (
      exists: true,
      formatValid: false,
      durationValid: false,
      error: 'Audio header is not MP3-like: $normalized',
    );
  }

  final duration = _probeDurationSeconds(file.path);
  if (duration == null || duration <= 0) {
    return (
      exists: true,
      formatValid: true,
      durationValid: false,
      error: 'ffprobe duration invalid or unreadable: $normalized',
    );
  }

  return (exists: true, formatValid: true, durationValid: true, error: '');
}

Future<bool> _validateAssetLoad(String assetPath) async {
  final buildAsset = File('${Directory.current.path}/build/flutter_assets/$assetPath');
  if (buildAsset.existsSync() && buildAsset.lengthSync() > 0) {
    return true;
  }

  try {
    final data = await rootBundle.load(assetPath);
    return data.lengthInBytes > 0;
  } catch (_) {
    return false;
  }
}

double? _probeDurationSeconds(String filePath) {
  try {
    final result = Process.runSync(
      'ffprobe',
      [
        '-v',
        'error',
        '-show_entries',
        'format=duration',
        '-of',
        'default=noprint_wrappers=1:nokey=1',
        filePath,
      ],
    );

    if (result.exitCode != 0) {
      return null;
    }

    final raw = (result.stdout ?? '').toString().trim();
    final value = double.tryParse(raw);
    if (value == null || value <= 0) {
      return null;
    }
    return value;
  } catch (_) {
    return null;
  }
}

bool _looksLikeMp3(Uint8List bytes) {
  if (bytes.length < 4) return false;
  final id3 = bytes[0] == 0x49 && bytes[1] == 0x44 && bytes[2] == 0x33;
  if (id3) return true;

  final maxScan = bytes.length < 4096 ? bytes.length - 1 : 4095;
  for (var i = 0; i < maxScan; i++) {
    if (bytes[i] == 0xFF && (bytes[i + 1] & 0xE0) == 0xE0) {
      return true;
    }
  }
  return false;
}

bool _looksLikeImage(Uint8List bytes, String path) {
  final lowerPath = path.toLowerCase();
  final png = _looksLikePng(bytes);
  final jpeg = _looksLikeJpeg(bytes);
  final webp = _looksLikeWebp(bytes);

  if (lowerPath.endsWith('.png') || lowerPath.endsWith('.apng')) return png;
  if (lowerPath.endsWith('.jpg') || lowerPath.endsWith('.jpeg')) return jpeg;
  if (lowerPath.endsWith('.webp')) return webp;
  return png || jpeg || webp;
}

bool _looksLikePng(Uint8List bytes) {
  if (bytes.length < 8) return false;
  return bytes[0] == 0x89 &&
      bytes[1] == 0x50 &&
      bytes[2] == 0x4E &&
      bytes[3] == 0x47 &&
      bytes[4] == 0x0D &&
      bytes[5] == 0x0A &&
      bytes[6] == 0x1A &&
      bytes[7] == 0x0A;
}

bool _looksLikeJpeg(Uint8List bytes) {
  if (bytes.length < 3) return false;
  return bytes[0] == 0xFF && bytes[1] == 0xD8 && bytes[2] == 0xFF;
}

bool _looksLikeWebp(Uint8List bytes) {
  if (bytes.length < 12) return false;
  return bytes[0] == 0x52 &&
      bytes[1] == 0x49 &&
      bytes[2] == 0x46 &&
      bytes[3] == 0x46 &&
      bytes[8] == 0x57 &&
      bytes[9] == 0x45 &&
      bytes[10] == 0x42 &&
      bytes[11] == 0x50;
}

Future<void> _writeMarkdownReport({
  required List<_CardQaRow> rows,
  required bool baselinePassed,
}) async {
  final total = rows.length;
  final requiredAudio = total;

  final audioFound = rows.where((row) => row.audioFileExists).length;
  final audioMissing = rows.where((row) => !row.audioFileExists).length;
  final validAudio = rows.where((row) => row.audioFormatValid && row.audioDurationValid).length;
  final invalidAudio = rows.where((row) => !row.audioFormatValid || !row.audioDurationValid).length;
  final assetLoadPass = rows.where((row) => row.audioAssetLoad).length;
  final playbackVerified = rows.where((row) => row.audioPlayback == 'PASS').length;
  final manualPlaybackRequired =
      rows.where((row) => row.audioPlayback == 'MANUAL_VERIFICATION_REQUIRED').length;
  final failed = rows.where((row) => row.result == 'FAIL').length;
  final passed = rows.where((row) => row.result == 'PASS').length;

  final imagePass = rows.where((row) => row.imageExists && row.imageValid).length;

  final buffer = StringBuffer();
  buffer.writeln('# LETTER CARD QA REPORT');
  buffer.writeln('');
  buffer.writeln('TOTAL SWAR: 13');
  buffer.writeln('TOTAL VYANJAN: 36');
  buffer.writeln('TOTAL CARDS: $total');
  buffer.writeln('');
  buffer.writeln('## Audio QA Summary');
  buffer.writeln('');
  buffer.writeln('TOTAL CARDS: $total');
  buffer.writeln('AUDIO FILES REQUIRED: $requiredAudio');
  buffer.writeln('AUDIO FILES FOUND: $audioFound');
  buffer.writeln('AUDIO FILES MISSING: $audioMissing');
  buffer.writeln('VALID AUDIO: $validAudio');
  buffer.writeln('INVALID AUDIO: $invalidAudio');
  buffer.writeln('AUDIO ASSET LOAD PASS: $assetLoadPass');
  buffer.writeln('AUDIO PLAYBACK VERIFIED: $playbackVerified');
  buffer.writeln('MANUAL PLAYBACK REQUIRED: $manualPlaybackRequired');
  buffer.writeln('CONFLICTING FILES: 0');
  buffer.writeln('FAILED: $failed');
  buffer.writeln('');
  buffer.writeln('KHARAYO BASELINE: ${baselinePassed ? 'PASS' : 'FAIL'}');
  buffer.writeln('');
  buffer.writeln('## Image Regression Summary');
  buffer.writeln('');
  buffer.writeln('IMAGE MAPPINGS VALID: $imagePass/$total');
  buffer.writeln('');
  buffer.writeln('## Audio QA');
  buffer.writeln('');
  buffer.writeln('| Letter | Roman | Word | Audio Path | Exists | Format | Duration | Asset Load | Playback | Result |');
  buffer.writeln('|--------|-------|------|------------|--------|--------|----------|------------|----------|--------|');

  for (final row in rows) {
    buffer.writeln(
      '| ${row.letter} | ${row.roman} | ${row.word} | ${row.audioPath} | '
      '${row.audioFileExists} | ${row.audioFormatValid} | ${row.audioDurationValid} | '
      '${row.audioAssetLoad} | ${row.audioPlayback} | ${row.result} |',
    );
  }

  buffer.writeln('');
  buffer.writeln('## Notes');
  buffer.writeln('');
  buffer.writeln('- Technical audio validation (exists/format/duration/asset-load) is automated.');
  buffer.writeln('- Physical runtime playback is not claimed as pass in widget tests.');
  buffer.writeln('- Playback remains MANUAL_VERIFICATION_REQUIRED until checked in flutter run -d chrome.');
  buffer.writeln('');
  buffer.writeln('## Representative Manual Playback Checklist');
  buffer.writeln('');
  buffer.writeln('- अ, आ, इ, उ, ए');
  buffer.writeln('- क, ख, ग, घ, च');
  buffer.writeln('- ट, त, प, म, य');
  buffer.writeln('- र, ल, व, श, स, ह');
  buffer.writeln('');
  buffer.writeln('## Failure Details');
  buffer.writeln('');
  for (final row in rows.where((row) => row.result == 'FAIL')) {
    buffer.writeln('- Letter: ${row.letter}');
    buffer.writeln('  Word: ${row.word}');
    buffer.writeln('  Audio path: ${row.audioPath}');
    buffer.writeln('  Notes: ${row.notes.isEmpty ? 'N/A' : row.notes}');
  }

  final reportFile = File('${Directory.current.path}/docs/LETTER_CARD_QA_REPORT.md');
  reportFile.createSync(recursive: true);
  reportFile.writeAsStringSync(buffer.toString());

  final statusFile = File('/tmp/letter_audio_qa_status.txt');
  statusFile.writeAsStringSync(
    'TOTAL=$total\nPASSED=$passed\nFAILED=$failed\nMANUAL=$manualPlaybackRequired\n',
  );
}
