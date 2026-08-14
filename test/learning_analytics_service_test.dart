import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/learning_analytics_service.dart';
import 'package:nepali_learning_app/features/learn/domain/student_profile.dart';

class InMemoryLearningAnalyticsRepository implements LearningAnalyticsRepositoryContract {
  final List<LearningEvent> _events = <LearningEvent>[];

  @override
  Future<void> saveEvent(LearningEvent event) async {
    _events.add(event);
  }

  @override
  Future<List<LearningEvent>> getEvents() async => _events;

  @override
  Future<void> clear() async {
    _events.clear();
  }
}

void main() {
  test('tracks and summarizes learning events', () async {
    final repository = InMemoryLearningAnalyticsRepository();
    final service = LearningAnalyticsService(repository: repository);

    await service.trackEvent(eventType: 'Lesson Started', lessonId: 'vowel-a');
    await service.trackEvent(eventType: 'Lesson Completed', lessonId: 'vowel-a');
    await service.trackEvent(eventType: 'Word Learned', lessonId: 'vowel-a', metadata: {'difficulty': 'ख'});
    await service.trackEvent(eventType: 'Speaking Practice Completed', lessonId: 'vowel-a');

    final metrics = await service.buildMetricsSummary(events: await repository.getEvents());
    final parentInsights = await service.buildParentInsights(events: await repository.getEvents());

    expect(metrics.lessonCompletionRate, greaterThan(0));
    expect(metrics.vocabularyGrowth, 1);
    expect(metrics.speakingPracticeFrequency, 1);
    expect(parentInsights.wordsLearned, 1);
    expect(parentInsights.lessonsCompleted, 1);
  });
}
