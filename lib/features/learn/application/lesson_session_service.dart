import 'package:shared_preferences/shared_preferences.dart';

class LessonSession {
  const LessonSession({
    required this.lessonId,
    required this.currentStep,
    required this.completed,
    required this.lastUpdatedAt,
  });

  final String lessonId;
  final int currentStep;
  final bool completed;
  final DateTime lastUpdatedAt;
}

class LessonSessionService {
  static const _prefix = 'lesson_session_';

  Future<void> saveSession({
    required String lessonId,
    required int currentStep,
    required bool completed,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final session = LessonSession(
      lessonId: lessonId,
      currentStep: currentStep,
      completed: completed,
      lastUpdatedAt: DateTime.now(),
    );
    await prefs.setString(
      '$_prefix$lessonId',
      '${session.lessonId}|${session.currentStep}|${session.completed}|${session.lastUpdatedAt.toIso8601String()}',
    );
  }

  Future<LessonSession?> getSession(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_prefix$lessonId');
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final parts = raw.split('|');
    if (parts.length < 4) {
      return null;
    }

    return LessonSession(
      lessonId: parts[0],
      currentStep: int.tryParse(parts[1]) ?? 0,
      completed: parts[2].toLowerCase() == 'true',
      lastUpdatedAt: DateTime.parse(parts[3]),
    );
  }

  Future<void> clearSession(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_prefix$lessonId');
  }
}
