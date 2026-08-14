import '../domain/app_user.dart';

class ProductionPlatformService {
  bool canAccessDashboard(AppUser user) {
    return user.roles.contains(UserRole.parent) ||
        user.roles.contains(UserRole.teacher) ||
        user.roles.contains(UserRole.administrator);
  }

  bool canManageChildren(AppUser user) {
    return user.roles.contains(UserRole.parent) ||
        user.roles.contains(UserRole.administrator);
  }

  bool canPublishContent(AppUser user) {
    return user.roles.contains(UserRole.teacher) ||
        user.roles.contains(UserRole.administrator);
  }
}
