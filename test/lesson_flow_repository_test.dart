import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';
import 'package:nepali_learning_app/features/learn/data/lesson_flow_repository.dart';

void main() {
  group('LessonFlowRepository', () {
    test('builds a lesson flow from structured lesson content', () {
      final repository = LessonFlowRepository(
        contentRepository: ContentRepository(),
      );

      final flow = repository.getLessonFlow('vowel-a');

      expect(flow, isNotNull);
      expect(flow!.letter, 'अ');
      expect(flow.quizOptions, contains('अ'));
      expect(flow.rewardMessage, contains('XP'));
    });
  });
}
