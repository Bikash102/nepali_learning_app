import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/lesson_flow_repository.dart';

void main() {
  test('returns structured lesson flow for the first lesson', () {
    final repository = LessonFlowRepository();

    final flow = repository.getLessonFlow('vowel-a');

    expect(flow, isNotNull);
    expect(flow!.title, 'अ');
    expect(flow.quizOptions, contains('अ'));
  });
}
