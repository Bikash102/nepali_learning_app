import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/learning_progress.dart';

abstract class ProgressRepositoryContract {
  Future<LearningProgress?> getProgress(String lessonId);
  Future<void> saveProgress(LearningProgress progress);
  Future<List<LearningProgress>> getAllProgress();
}

class InMemoryProgressRepository implements ProgressRepositoryContract {
  final Map<String, LearningProgress> _store = <String, LearningProgress>{};

  @override
  Future<LearningProgress?> getProgress(String lessonId) async {
    return _store[lessonId];
  }

  @override
  Future<void> saveProgress(LearningProgress progress) async {
    _store[progress.lessonId] = progress;
  }

  @override
  Future<List<LearningProgress>> getAllProgress() async {
    return _store.values.toList();
  }
}

class SharedPreferencesProgressRepository
    implements ProgressRepositoryContract {
  static const String _storageKey = 'learning_progress';

  @override
  Future<LearningProgress?> getProgress(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final entries = decoded['entries'] as List<dynamic>;
    for (final entry in entries) {
      final map = entry as Map<String, dynamic>;
      if (map['lessonId'] == lessonId) {
        return LearningProgress(
          lessonId: map['lessonId'] as String,
          completed: map['completed'] as bool,
          streak: map['streak'] as int,
          lastUpdatedAt: map['lastUpdatedAt'] == null
              ? null
              : DateTime.parse(map['lastUpdatedAt'] as String),
        );
      }
    }

    return null;
  }

  @override
  Future<void> saveProgress(LearningProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    final entries = <Map<String, dynamic>>[];

    if (raw != null && raw.isNotEmpty) {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final existingEntries = decoded['entries'] as List<dynamic>;
      for (final entry in existingEntries) {
        entries.add(entry as Map<String, dynamic>);
      }
    }

    final existingIndex = entries.indexWhere(
      (entry) => entry['lessonId'] == progress.lessonId,
    );
    if (existingIndex >= 0) {
      entries[existingIndex] = {
        'lessonId': progress.lessonId,
        'completed': progress.completed,
        'streak': progress.streak,
        'lastUpdatedAt': progress.lastUpdatedAt?.toIso8601String(),
      };
    } else {
      entries.add({
        'lessonId': progress.lessonId,
        'completed': progress.completed,
        'streak': progress.streak,
        'lastUpdatedAt': progress.lastUpdatedAt?.toIso8601String(),
      });
    }

    await prefs.setString(_storageKey, jsonEncode({'entries': entries}));
  }

  @override
  Future<List<LearningProgress>> getAllProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final entries = decoded['entries'] as List<dynamic>;
    return entries.map((entry) {
      final map = entry as Map<String, dynamic>;
      return LearningProgress(
        lessonId: map['lessonId'] as String,
        completed: map['completed'] as bool,
        streak: map['streak'] as int,
        lastUpdatedAt: map['lastUpdatedAt'] == null
            ? null
            : DateTime.parse(map['lastUpdatedAt'] as String),
      );
    }).toList();
  }
}
