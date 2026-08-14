import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/beta_testing_service.dart';
import 'package:nepali_learning_app/features/learn/domain/student_profile.dart';

void main() {
  test('builds beta groups and metrics for release planning', () async {
    final service = BetaTestingService();
    final groups = service.buildGroups();
    final feedback = <BetaFeedbackEntry>[
      BetaFeedbackEntry(id: 'f1', userRole: 'parent', feedbackType: 'audio_quality', message: 'Audio was hard to hear', priority: 'high', timestamp: DateTime(2026, 8, 2)),
    ];

    final metrics = await service.buildMetrics(
      events: [
        LearningEvent(id: 'e1', eventType: 'Lesson Completed', lessonId: 'vowel-a', timestamp: DateTime(2026, 8, 2), metadata: const {}),
      ],
      feedbackEntries: feedback,
    );

    expect(groups.length, 4);
    expect(metrics.activeUsers, 2);
    expect(metrics.mostPopularLessons, isNotEmpty);
    expect(metrics.commonProblems, contains('audio_quality'));
    expect(service.buildReleaseStage(completedStages: 2), 'Family beta');
  });
}
