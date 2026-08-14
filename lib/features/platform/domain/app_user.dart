class AppUser {
  const AppUser({
    required this.id,
    required this.roles,
    required this.profile,
  });

  final String id;
  final List<UserRole> roles;
  final UserProfile profile;
}

enum UserRole {
  anonymous,
  parent,
  teacher,
  administrator,
}

class UserProfile {
  const UserProfile({
    required this.displayName,
    required this.preferredLanguage,
    required this.accessibilitySettings,
  });

  final String displayName;
  final String preferredLanguage;
  final Map<String, dynamic> accessibilitySettings;
}
