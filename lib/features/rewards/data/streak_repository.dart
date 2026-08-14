import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/learning_streak.dart';

class StreakRepository {
  static const _storageKey = 'learning_streak';

  Future<LearningStreak?> getStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return LearningStreak(
      currentStreak: decoded['currentStreak'] as int,
      longestStreak: decoded['longestStreak'] as int,
      lastLearningDate: decoded['lastLearningDate'] == null
          ? null
          : DateTime.parse(decoded['lastLearningDate'] as String),
      totalLearningDays: decoded['totalLearningDays'] as int,
      streakStatus: decoded['streakStatus'] as String,
    );
  }

  Future<void> saveStreak(LearningStreak streak) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode({
        'currentStreak': streak.currentStreak,
        'longestStreak': streak.longestStreak,
        'lastLearningDate': streak.lastLearningDate?.toIso8601String(),
        'totalLearningDays': streak.totalLearningDays,
        'streakStatus': streak.streakStatus,
      }),
    );
  }

  Future<void> clearStreak() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
