class PermissionService {
  const PermissionService();

  Map<String, bool> buildPermissions({
    required bool parentConsent,
    required String role,
    required int childAge,
  }) {
    final isChild = role == 'child';
    final isParent = role == 'parent';
    final safeModeEnabled = parentConsent && childAge < 13;

    return {
      'screenTimeEnabled': parentConsent || isParent,
      'voiceEnabled': parentConsent || isParent || isChild,
      'safeModeEnabled': safeModeEnabled,
      'contentLevelLocked': childAge < 8,
    };
  }
}
