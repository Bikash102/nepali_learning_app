import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/education_platform/data/education_platform_repository.dart';
import 'package:nepali_learning_app/features/education_platform/domain/education_platform_models.dart';

void main() {
  group('Education platform scaffolding', () {
    test('teacher role includes classroom and assignment permissions', () {
      final repository = EducationPlatformRepository();
      final teacherRole = repository.getRoleDefinitions().firstWhere(
        (role) => role.role == EducationRole.teacher,
      );

      expect(teacherRole.permissions, contains('Create classroom'));
      expect(teacherRole.permissions, contains('Assign lessons'));
      expect(teacherRole.responsibilities, contains('Monitor progress'));
    });

    test('repository returns assignments with due dates and xp rewards', () {
      final repository = EducationPlatformRepository();
      final assignments = repository.getAssignments();

      expect(assignments, isNotEmpty);
      expect(assignments.first.dueDate, isNotNull);
      expect(assignments.first.xpReward, greaterThan(0));
    });

    test('repository exposes a school and classroom model for future portals', () {
      final repository = EducationPlatformRepository();

      expect(repository.getSchools(), isNotEmpty);
      expect(repository.getClassrooms(), isNotEmpty);
      expect(repository.getReports(), isNotEmpty);
    });
  });
}
