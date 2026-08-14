import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/pronunciation_session.dart';

class PracticeSessionRepository {
  static const String _storageKey = 'pronunciation_practice_sessions';

  Future<List<PronunciationSession>> getAllSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((entry) {
      final map = entry as Map<String, dynamic>;
      return PronunciationSession(
        lessonId: map['lessonId'] as String,
        targetText: map['targetText'] as String,
        practiceCount: map['practiceCount'] as int,
        recordingDurationSeconds: map['recordingDurationSeconds'] as int,
        feedback: map['feedback'] as String,
        timestamp: DateTime.parse(map['timestamp'] as String),
        recordingPath: map['recordingPath'] as String?,
        isRecording: map['isRecording'] as bool? ?? false,
        hasRecording: map['hasRecording'] as bool? ?? false,
        hasPlayback: map['hasPlayback'] as bool? ?? false,
        completed: map['completed'] as bool? ?? false,
      );
    }).toList();
  }

  Future<void> saveSession(PronunciationSession session) async {
    final prefs = await SharedPreferences.getInstance();
    final sessions = await getAllSessions();
    sessions.add(session);
    final encoded = jsonEncode(
      sessions.map((entry) => {
        'lessonId': entry.lessonId,
        'targetText': entry.targetText,
        'practiceCount': entry.practiceCount,
        'recordingDurationSeconds': entry.recordingDurationSeconds,
        'feedback': entry.feedback,
        'timestamp': entry.timestamp.toIso8601String(),
        'recordingPath': entry.recordingPath,
        'isRecording': entry.isRecording,
        'hasRecording': entry.hasRecording,
        'hasPlayback': entry.hasPlayback,
        'completed': entry.completed,
      }).toList(),
    );
    await prefs.setString(_storageKey, encoded);
  }
}
