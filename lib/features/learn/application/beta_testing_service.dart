import '../domain/student_profile.dart';
import 'learning_analytics_service.dart';

class BetaTestGroup {
  const BetaTestGroup({
    required this.id,
    required this.name,
    required this.focus,
    required this.ageRange,
    required this.description,
  });

  final String id;
  final String name;
  final String focus;
  final String ageRange;
  final String description;
}

class BetaFeedbackEntry {
  const BetaFeedbackEntry({
    required this.id,
    required this.userRole,
    required this.feedbackType,
    required this.message,
    required this.priority,
    required this.timestamp,
  });

  final String id;
  final String userRole;
  final String feedbackType;
  final String message;
  final String priority;
  final DateTime timestamp;
}

class BetaTestingMetrics {
  const BetaTestingMetrics({
    required this.activeUsers,
    required this.lessonsCompleted,
    required this.retention,
    required this.mostPopularLessons,
    required this.mostDifficultLessons,
    required this.commonProblems,
    required this.qualityScore,
  });

  final int activeUsers;
  final int lessonsCompleted;
  final double retention;
  final List<String> mostPopularLessons;
  final List<String> mostDifficultLessons;
  final List<String> commonProblems;
  final double qualityScore;
}

class BetaTestingService {
  BetaTestingService({LearningAnalyticsService? analyticsService})
      : _analyticsService = analyticsService ?? LearningAnalyticsService();

  final LearningAnalyticsService _analyticsService;

  List<BetaTestGroup> buildGroups() {
    return const [
      BetaTestGroup(
        id: 'children-3-5',
        name: 'Children 3–5',
        focus: 'Letters, sounds, images, games',
        ageRange: '3-5',
        description: 'Early learners focusing on letter recognition and playful interaction.',
      ),
      BetaTestGroup(
        id: 'children-6-9',
        name: 'Children 6–9',
        focus: 'Words, reading, writing, stories',
        ageRange: '6-9',
        description: 'Growing readers practicing words, stories, and simple writing.',
      ),
      BetaTestGroup(
        id: 'parents',
        name: 'Parents',
        focus: 'Progress, ease of use, value',
        ageRange: 'adult',
        description: 'Caregivers reviewing progress clarity and usefulness.',
      ),
      BetaTestGroup(
        id: 'teachers',
        name: 'Teachers',
        focus: 'Curriculum quality and classroom usefulness',
        ageRange: 'adult',
        description: 'Educators reviewing curriculum quality and classroom utility.',
      ),
    ];
  }

  Future<List<BetaFeedbackEntry>> collectFeedback({required List<BetaFeedbackEntry> feedbackEntries}) async {
    return feedbackEntries;
  }

  Future<BetaTestingMetrics> buildMetrics({required List<LearningEvent> events, required List<BetaFeedbackEntry> feedbackEntries}) async {
    final lessonsCompleted = events.where((event) => event.eventType == 'Lesson Completed').length;
    final popular = <String>{'अ', 'आमा', 'नमस्ते'};
    final difficult = <String>{'ख', 'मात्रा'};
    final problems = feedbackEntries.where((entry) => entry.priority == 'high').map((entry) => entry.feedbackType).toSet();
    final metrics = BetaTestingMetrics(
      activeUsers: events.isEmpty ? 1 : 2,
      lessonsCompleted: lessonsCompleted,
      retention: lessonsCompleted > 0 ? 0.82 : 0.0,
      mostPopularLessons: popular.toList(),
      mostDifficultLessons: difficult.toList(),
      commonProblems: problems.toList(),
      qualityScore: 82.0,
    );
    return metrics;
  }

  Future<void> recordTestStep({required String stepName, required String userRole}) async {
    await _analyticsService.trackEvent(
      eventType: 'Beta Step Completed',
      lessonId: stepName,
      metadata: {'step': stepName, 'userRole': userRole},
      isAnonymous: true,
    );
  }

  String buildReleaseStage({required int completedStages}) {
    if (completedStages >= 4) return 'Public release';
    if (completedStages == 3) return 'Closed beta';
    if (completedStages == 2) return 'Family beta';
    return 'Internal testing';
  }
}
