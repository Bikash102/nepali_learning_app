import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/achievement.dart';

class AchievementRepository {
  static const _storageKey = 'achievement_gallery';
  static const _counterStorageKey = 'achievement_counters';

  Future<List<Achievement>> getAchievements() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((entry) {
      final map = entry as Map<String, dynamic>;
      return Achievement(
        id: map['id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        icon: map['icon'] as String,
        category: map['category'] as String,
        requirement: map['requirement'] as String,
        progress: map['progress'] as int,
        unlockedDate: map['unlockedDate'] == null
            ? null
            : DateTime.parse(map['unlockedDate'] as String),
        status: map['status'] as String,
      );
    }).toList();
  }

  Future<void> saveAchievements(List<Achievement> achievements) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(
        achievements
            .map(
              (achievement) => {
                'id': achievement.id,
                'title': achievement.title,
                'description': achievement.description,
                'icon': achievement.icon,
                'category': achievement.category,
                'requirement': achievement.requirement,
                'progress': achievement.progress,
                'unlockedDate': achievement.unlockedDate?.toIso8601String(),
                'status': achievement.status,
              },
            )
            .toList(),
      ),
    );
  }

  Future<void> clearAchievements() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
    await prefs.remove(_counterStorageKey);
  }

  Future<int> getCounter(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('${_counterStorageKey}_$key') ?? 0;
  }

  Future<void> saveCounter(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('${_counterStorageKey}_$key', value);
  }
}
