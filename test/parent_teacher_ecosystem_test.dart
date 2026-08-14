import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/notification_service.dart';
import 'package:nepali_learning_app/features/learn/application/permission_service.dart';
import 'package:nepali_learning_app/features/learn/application/report_service.dart';
import 'package:nepali_learning_app/features/learn/domain/assignment_model.dart';
import 'package:nepali_learning_app/features/learn/domain/classroom_model.dart';
import 'package:nepali_learning_app/features/learn/domain/teacher_model.dart';

void main() {
  group('Parent and teacher ecosystem', () {
    test('builds a parent weekly report from child progress', () {
      final service = ReportService();
      final report = service.buildWeeklyReport(
        completedLessons: 3,
        wordsLearned: 15,
        speakingPractices: 4,
        focusArea: 'क और ख',
      );

      expect(report.summary, contains('15 new words'));
      expect(report.lessonsCompleted, 3);
      expect(report.speakingPractices, 4);
    });

    test('allows parent controls when consent is granted', () {
      final service = PermissionService();
      final permissions = service.buildPermissions(
        parentConsent: true,
        role: 'parent',
        childAge: 7,
      );

      expect(permissions['screenTimeEnabled'], isTrue);
      expect(permissions['voiceEnabled'], isTrue);
      expect(permissions['safeModeEnabled'], isTrue);
    });

    test('creates a teacher notification for a new assignment', () {
      final service = NotificationService();
      final assignment = AssignmentModel(
        id: 'assignment-1',
        title: 'Letter practice',
        description: 'Practice क and ख',
        classroomId: 'class-1',
        dueDate: DateTime(2026, 8, 10),
        lessonIds: const ['lesson-1'],
        assignedTo: const ['student-1'],
      );

      final notification = service.createAssignmentNotification(assignment);
      expect(notification.title, contains('New assignment'));
      expect(notification.message, contains('Letter practice'));
    });

    test('supports teacher classroom summaries and role-based access', () {
      final teacher = TeacherModel(
        id: 'teacher-1',
        name: 'Ms. Sita',
        email: 'sita@example.com',
        schoolId: 'school-1',
        role: 'teacher',
      );
      final classroom = ClassroomModel(
        id: 'class-1',
        name: 'Class 2',
        teacherId: teacher.id,
        studentIds: const ['student-1', 'student-2'],
        lessonIds: const ['lesson-1'],
      );
      final summary = classroom.summaryForTeacher(teacher);

      expect(summary['studentCount'], 2);
      expect(summary['lessonCount'], 1);
      expect(summary['canManage'], isTrue);
    });
  });
}
