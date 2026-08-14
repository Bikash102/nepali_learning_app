import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/content_validator.dart';
import 'package:nepali_learning_app/features/learn/application/lesson_content_mapper.dart';
import 'package:nepali_learning_app/features/learn/data/content_loader.dart';
import 'package:nepali_learning_app/features/learn/domain/content_pack.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('content loader parses the bundled lesson pack', () async {
    final loader = ContentLoader(assetPath: 'assets/content/level1_pack.json');
    final pack = await loader.loadPack();

    expect(pack.lessons, isNotEmpty);
    expect(pack.lessons.first.id, 'vowel-a');
  });

  test('validator catches missing assets and duplicate ids', () async {
    final pack = ContentPack(
      id: 'invalid-pack',
      name: 'Invalid Pack',
      version: '1.0.0',
      lessons: [
        const LessonContent(
          id: 'dup',
          title: 'Dup',
          nepaliText: 'ध',
          romanization: 'dha',
          englishMeaning: 'Duplicate',
          audio: '',
          illustration: '',
          difficulty: 'beginner',
          estimatedDuration: 5,
          xpReward: 10,
          prerequisites: ['missing'],
          tags: ['test'],
          activities: [
            {'type': 'multipleChoice', 'prompt': 'Pick one', 'options': []},
          ],
        ),
        const LessonContent(
          id: 'dup',
          title: 'Dup 2',
          nepaliText: 'ध',
          romanization: 'dha',
          englishMeaning: 'Duplicate',
          audio: '',
          illustration: '',
          difficulty: 'beginner',
          estimatedDuration: 5,
          xpReward: 10,
          prerequisites: [],
          tags: ['test'],
          activities: [],
        ),
      ],
    );

    final issues = ContentValidator().validatePack(pack);

    final issueCodes = issues.map((issue) => issue.code).toList();
    expect(issueCodes, isNotEmpty);
    expect(issueCodes.any((code) => code == 'missing-audio' || code == 'missing-image' || code == 'duplicate-lesson' || code == 'broken-prerequisite' || code == 'empty-activities' || code == 'empty-quizzes'), isTrue);
  });

  test('mapper converts content into a lesson model', () {
    final content = const LessonContent(
      id: 'lesson-1',
      title: 'अ',
      nepaliText: 'अ',
      romanization: 'a',
      englishMeaning: 'The first vowel',
      audio: 'audio.mp3',
      illustration: 'image.png',
      difficulty: 'beginner',
      estimatedDuration: 6,
      xpReward: 12,
      prerequisites: [],
      tags: ['vowels'],
      activities: [
        {'type': 'listen', 'prompt': 'Hear the sound'},
      ],
    );

    final lesson = LessonContentMapper.toLesson(content);

    expect(lesson.id, 'lesson-1');
    expect(lesson.audioReferences, contains('audio.mp3'));
    expect(lesson.reward, '12 XP');
  });
}
