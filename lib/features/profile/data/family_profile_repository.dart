import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/family_profile.dart';

class FamilyProfileRepository {
  static const String _storageKey = 'family_profile';

  Future<void> saveProfile(FamilyProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_toJson(profile)));
  }

  Future<FamilyProfile?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return FamilyProfile(
      id: decoded['id'] as String,
      parentName: decoded['parentName'] as String,
      childName: decoded['childName'] as String,
      childLevel: decoded['childLevel'] as String,
      role: decoded['role'] as String,
      createdAt: DateTime.parse(decoded['createdAt'] as String),
      showPrivateInsights: decoded['showPrivateInsights'] as bool,
      allowPracticeReminders: decoded['allowPracticeReminders'] as bool,
    );
  }

  Future<void> clearProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }

  Map<String, dynamic> _toJson(FamilyProfile profile) {
    return {
      'id': profile.id,
      'parentName': profile.parentName,
      'childName': profile.childName,
      'childLevel': profile.childLevel,
      'role': profile.role,
      'createdAt': profile.createdAt.toIso8601String(),
      'showPrivateInsights': profile.showPrivateInsights,
      'allowPracticeReminders': profile.allowPracticeReminders,
    };
  }
}
