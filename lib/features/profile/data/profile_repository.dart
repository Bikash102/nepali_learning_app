import 'package:shared_preferences/shared_preferences.dart';

class ProfileRepository {
  static const _storageKey = 'selected_profile';

  Future<void> saveProfile(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, name);
  }

  Future<String?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_storageKey);
  }

  Future<void> clearProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
