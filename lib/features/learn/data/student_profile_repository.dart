import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/student_profile.dart';

class StudentProfileRepository {
  static const String _storageKey = 'adaptive_student_profile';

  Future<void> saveProfile(StudentProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_toJson(profile)));
  }

  Future<StudentProfile?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return StudentProfile(
      userId: decoded['userId'] as String,
      currentLevel: decoded['currentLevel'] as String,
      completedLessons: List<String>.from(decoded['completedLessons'] as List<dynamic>),
      masteredLetters: List<String>.from(decoded['masteredLetters'] as List<dynamic>),
      difficultLetters: List<String>.from(decoded['difficultLetters'] as List<dynamic>),
      vocabularyStrength: Map<String, double>.from(
        (decoded['vocabularyStrength'] as Map<String, dynamic>).map((key, value) => MapEntry(key, (value as num).toDouble())),
      ),
      speakingProgress: Map<String, String>.from(decoded['speakingProgress'] as Map<String, dynamic>),
      quizHistory: List<double>.from((decoded['quizHistory'] as List<dynamic>).map((value) => (value as num).toDouble())),
      practiceFrequency: Map<String, int>.from(
        (decoded['practiceFrequency'] as Map<String, dynamic>).map((key, value) => MapEntry(key, value as int)),
      ),
    );
  }

  Map<String, dynamic> _toJson(StudentProfile profile) {
    return {
      'userId': profile.userId,
      'currentLevel': profile.currentLevel,
      'completedLessons': profile.completedLessons,
      'masteredLetters': profile.masteredLetters,
      'difficultLetters': profile.difficultLetters,
      'vocabularyStrength': profile.vocabularyStrength,
      'speakingProgress': profile.speakingProgress,
      'quizHistory': profile.quizHistory,
      'practiceFrequency': profile.practiceFrequency,
    };
  }
}
