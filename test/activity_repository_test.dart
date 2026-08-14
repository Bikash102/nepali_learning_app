import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/data/activity_repository.dart';

void main() {
  test('returns structured learning activities for a lesson', () {
    final repository = ActivityRepository();

    final activities = repository.getActivitiesForLesson('alphabet-adventure');

    expect(activities, isNotEmpty);
    expect(activities.first.title, 'Observe');
  });
}
