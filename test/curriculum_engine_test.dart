import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/curriculum_engine_service.dart';

void main() {
  group('Curriculum engine', () {
    test('builds the expected curriculum stages and themes', () {
      final service = CurriculumEngineService();
      final stages = service.buildStages();

      expect(stages.length, 9);
      expect(stages.first.title, 'Nepali Alphabet');
      expect(stages.last.title, 'Listening');
    });

    test('builds age-group-specific lesson templates', () {
      final service = CurriculumEngineService();
      final lessons = service.buildLessonsForAgeGroup('7-9');

      expect(lessons, isNotEmpty);
      expect(lessons.first.difficulty, 'intermediate');
      expect(lessons.first.activities, isNotEmpty);
    });

    test('counts total planned lessons per age group', () {
      final service = CurriculumEngineService();
      expect(service.totalLessonCount('5-6'), 3);
      expect(service.totalLessonCount('10-12'), 3);
    });
  });
}
