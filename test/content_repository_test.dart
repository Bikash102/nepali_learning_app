import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';

void main() {
  group('ContentRepository', () {
    test('returns featured lessons from structured content', () {
      final repository = ContentRepository();

      final lessons = repository.getFeaturedLessons();

      expect(lessons, isNotEmpty);
      expect(lessons.first.title, 'अ');
      expect(lessons.first.level, 'Beginner');
    });

    test('returns learning pillars for the product experience', () {
      final repository = ContentRepository();

      final pillars = repository.getLearningPillars();

      expect(pillars, hasLength(4));
      expect(pillars.first.title, 'Language');
      expect(pillars.last.title, 'Intelligence');
    });
  });
}
