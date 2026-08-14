import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/daily_mission.dart';

class DailyMissionRepository {
  static const _storageKey = 'daily_missions';

  Future<List<DailyMission>> getMissions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((entry) {
      final map = entry as Map<String, dynamic>;
      return DailyMission(
        id: map['id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        icon: map['icon'] as String,
        progress: map['progress'] as int,
        target: map['target'] as int,
        reward: map['reward'] as String,
        completed: map['completed'] as bool,
        expiresAt: DateTime.parse(map['expiresAt'] as String),
        type: DailyMissionType.values.firstWhere(
          (type) => type.name == map['type'],
          orElse: () => DailyMissionType.lessonCompletion,
        ),
      );
    }).toList();
  }

  Future<void> saveMissions(List<DailyMission> missions) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      missions.map((mission) => {
        'id': mission.id,
        'title': mission.title,
        'description': mission.description,
        'icon': mission.icon,
        'progress': mission.progress,
        'target': mission.target,
        'reward': mission.reward,
        'completed': mission.completed,
        'expiresAt': mission.expiresAt.toIso8601String(),
        'type': mission.type.name,
      }).toList(),
    );
    await prefs.setString(_storageKey, encoded);
  }

  Future<void> clearMissions() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
