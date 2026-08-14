import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/recommendation_profile.dart';

class AdaptiveRecommendationRepository {
  static const String _storageKey = 'adaptive_recommendation_profile';

  Future<RecommendationProfile?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return RecommendationProfile(
      completedLessonIds: Set<String>.from(decoded['completedLessonIds'] as List<dynamic>),
      quizAccuracyByLesson: Map<String, double>.from(
        (decoded['quizAccuracyByLesson'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, (value as num).toDouble()),
        ),
      ),
      practiceFrequencyByLesson: Map<String, int>.from(
        (decoded['practiceFrequencyByLesson'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value as int),
        ),
      ),
      pronunciationPracticeCountByLesson: Map<String, int>.from(
        (decoded['pronunciationPracticeCountByLesson'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value as int),
        ),
      ),
      timeSpentByLesson: Map<String, int>.from(
        (decoded['timeSpentByLesson'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, value as int),
        ),
      ),
      currentStreak: decoded['currentStreak'] as int,
      reviewHistory: List<String>.from(decoded['reviewHistory'] as List<dynamic>),
      lastCompletedLessonId: decoded['lastCompletedLessonId'] as String?,
      lastActivityAt: decoded['lastActivityAt'] == null
          ? null
          : DateTime.parse(decoded['lastActivityAt'] as String),
    );
  }

  Future<void> saveProfile(RecommendationProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode({
        'completedLessonIds': profile.completedLessonIds.toList(),
        'quizAccuracyByLesson': profile.quizAccuracyByLesson,
        'practiceFrequencyByLesson': profile.practiceFrequencyByLesson,
        'pronunciationPracticeCountByLesson': profile.pronunciationPracticeCountByLesson,
        'timeSpentByLesson': profile.timeSpentByLesson,
        'currentStreak': profile.currentStreak,
        'reviewHistory': profile.reviewHistory,
        'lastCompletedLessonId': profile.lastCompletedLessonId,
        'lastActivityAt': profile.lastActivityAt?.toIso8601String(),
      }),
    );
  }
}
