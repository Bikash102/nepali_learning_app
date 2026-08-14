import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/student_profile.dart';

abstract class LearningAnalyticsRepositoryContract {
  Future<void> saveEvent(LearningEvent event);
  Future<List<LearningEvent>> getEvents();
  Future<void> clear();
}

class SharedPreferencesLearningAnalyticsRepository implements LearningAnalyticsRepositoryContract {
  static const String _storageKey = 'learning_analytics_events';

  @override
  Future<void> saveEvent(LearningEvent event) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = await getEvents();
    existing.add(event);
    final encoded = jsonEncode(existing.map((entry) => {
      'id': entry.id,
      'eventType': entry.eventType,
      'lessonId': entry.lessonId,
      'timestamp': entry.timestamp.toIso8601String(),
      'metadata': entry.metadata,
      'isAnonymous': entry.isAnonymous,
    }).toList());
    await prefs.setString(_storageKey, encoded);
  }

  @override
  Future<List<LearningEvent>> getEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((entry) {
      final map = entry as Map<String, dynamic>;
      return LearningEvent(
        id: map['id']?.toString() ?? '',
        eventType: map['eventType']?.toString() ?? '',
        lessonId: map['lessonId']?.toString() ?? '',
        timestamp: DateTime.parse(map['timestamp']?.toString() ?? DateTime.now().toIso8601String()),
        metadata: Map<String, dynamic>.from(map['metadata'] as Map? ?? const {}),
        isAnonymous: map['isAnonymous'] as bool? ?? true,
      );
    }).toList();
  }

  @override
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}

class LearningAnalyticsService {
  LearningAnalyticsService({LearningAnalyticsRepositoryContract? repository})
      : _repository = repository ?? SharedPreferencesLearningAnalyticsRepository();

  final LearningAnalyticsRepositoryContract _repository;

  Future<void> trackEvent({
    required String eventType,
    required String lessonId,
    Map<String, dynamic> metadata = const {},
    bool isAnonymous = true,
  }) async {
    final event = LearningEvent(
      id: '${eventType}_${DateTime.now().microsecondsSinceEpoch}',
      eventType: eventType,
      lessonId: lessonId,
      timestamp: DateTime.now(),
      metadata: Map<String, dynamic>.from(metadata),
      isAnonymous: isAnonymous,
    );
    await _repository.saveEvent(event);
  }

  Future<LearningMetricsSummary> buildMetricsSummary({required List<LearningEvent> events}) async {
    final completedLessons = events.where((event) => event.eventType == 'Lesson Completed').length;
    final quizCompleted = events.where((event) => event.eventType == 'Quiz Completed').length;
    final quizStarted = events.where((event) => event.eventType == 'Quiz Started').length;
    final speakingCompleted = events.where((event) => event.eventType == 'Speaking Practice Completed').length;
    final wordLearned = events.where((event) => event.eventType == 'Word Learned').length;
    final difficultAreas = <String>{};
    for (final event in events) {
      final difficulty = event.metadata['difficulty']?.toString();
      if (difficulty != null && difficulty.isNotEmpty) {
        difficultAreas.add(difficulty);
      }
    }

    final quizAccuracy = quizStarted == 0 ? 0.0 : (quizCompleted / quizStarted) * 100;
    return LearningMetricsSummary(
      dailyLearningTimeMinutes: events.length * 2,
      weeklyProgressPercent: completedLessons * 10.0,
      lessonCompletionRate: completedLessons == 0 ? 0.0 : (completedLessons / (completedLessons + 1)) * 100,
      quizAccuracy: quizAccuracy,
      vocabularyGrowth: wordLearned,
      speakingPracticeFrequency: speakingCompleted,
      learningStreak: completedLessons.clamp(0, 7),
      difficultAreas: difficultAreas.toList(),
      recommendations: _buildRecommendations(difficultAreas),
    );
  }

  Future<ParentInsightsReport> buildParentInsights({required List<LearningEvent> events}) async {
    final lessonsCompleted = events.where((event) => event.eventType == 'Lesson Completed').length;
    final speakingPractices = events.where((event) => event.eventType == 'Speaking Practice Completed').length;
    final wordsLearned = events.where((event) => event.eventType == 'Word Learned').length;
    final focusArea = events.where((event) => event.eventType == 'Letter Mastered').isEmpty ? 'मात्रा' : 'सुरु';
    return ParentInsightsReport(
      weeklySummary: 'This week your child learned $wordsLearned words, completed $lessonsCompleted lessons, and practiced speaking $speakingPractices times.',
      wordsLearned: wordsLearned,
      lessonsCompleted: lessonsCompleted,
      speakingPractices: speakingPractices,
      focusArea: focusArea,
    );
  }

  Future<TeacherInsightSummary> buildTeacherInsights({required List<LearningEvent> events}) async {
    final progressByStudent = <String, double>{'student-a': 0.0};
    final difficulties = <String>{};
    for (final event in events) {
      final difficulty = event.metadata['difficulty']?.toString();
      if (difficulty != null && difficulty.isNotEmpty) {
        difficulties.add(difficulty);
      }
    }
    return TeacherInsightSummary(
      studentProgress: progressByStudent,
      commonDifficulties: difficulties.toList(),
      lessonCompletion: events.where((event) => event.eventType == 'Lesson Completed').length.toDouble(),
      assessmentResults: {'quiz': events.where((event) => event.eventType == 'Quiz Completed').length.toDouble()},
    );
  }

  List<String> _buildRecommendations(Set<String> difficultAreas) {
    if (difficultAreas.isEmpty) {
      return const ['Keep the current pace and offer one short review.'];
    }
    return difficultAreas.map((area) => 'Extra practice for $area').toList();
  }
}
