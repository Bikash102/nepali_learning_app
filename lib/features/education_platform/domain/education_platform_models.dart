enum EducationRole {
  student,
  parent,
  teacher,
  schoolAdministrator,
  contentAuthor,
  platformAdministrator,
  futureAiTutor,
}

enum AssignmentStatus {
  pending,
  inProgress,
  completed,
  overdue,
}

enum SyncState {
  synced,
  pending,
  failed,
}

class School {
  const School({
    required this.id,
    required this.name,
    required this.type,
    required this.location,
    required this.programs,
  });

  final String id;
  final String name;
  final String type;
  final String location;
  final List<String> programs;
}

class Classroom {
  const Classroom({
    required this.id,
    required this.name,
    required this.schoolId,
    required this.teacherId,
    required this.studentIds,
    required this.courseId,
    required this.schedulePattern,
    required this.isActive,
  });

  final String id;
  final String name;
  final String schoolId;
  final String teacherId;
  final List<String> studentIds;
  final String? courseId;
  final String schedulePattern;
  final bool isActive;
}

class Teacher {
  const Teacher({
    required this.id,
    required this.name,
    required this.email,
    required this.managedClassroomIds,
    required this.specialties,
  });

  final String id;
  final String name;
  final String email;
  final List<String> managedClassroomIds;
  final List<String> specialties;
}

class Student {
  const Student({
    required this.id,
    required this.name,
    required this.gradeLevel,
    required this.parentId,
    required this.classroomIds,
    required this.currentGoals,
    required this.isActive,
  });

  final String id;
  final String name;
  final String gradeLevel;
  final String parentId;
  final List<String> classroomIds;
  final List<String> currentGoals;
  final bool isActive;
}

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.gradeLevel,
    required this.lessonIds,
    required this.skillAreas,
    required this.isActive,
  });

  final String id;
  final String title;
  final String gradeLevel;
  final List<String> lessonIds;
  final List<String> skillAreas;
  final bool isActive;
}

class Assignment {
  const Assignment({
    required this.id,
    required this.title,
    required this.classroomId,
    required this.dueDate,
    required this.requiredLessons,
    required this.requiredScore,
    required this.xpReward,
    required this.status,
    required this.teacherComment,
    required this.syncState,
  });

  final String id;
  final String title;
  final String classroomId;
  final DateTime dueDate;
  final List<String> requiredLessons;
  final double requiredScore;
  final int xpReward;
  final AssignmentStatus status;
  final String? teacherComment;
  final SyncState syncState;
}

class LessonSchedule {
  const LessonSchedule({
    required this.id,
    required this.classroomId,
    required this.lessonId,
    required this.scheduledFor,
    required this.mode,
    required this.notes,
  });

  final String id;
  final String classroomId;
  final String lessonId;
  final DateTime scheduledFor;
  final String mode;
  final String notes;
}

class Attendance {
  const Attendance({
    required this.studentId,
    required this.classroomId,
    required this.date,
    required this.status,
    required this.notes,
  });

  final String studentId;
  final String classroomId;
  final DateTime date;
  final String status;
  final String? notes;
}

class ProgressReport {
  const ProgressReport({
    required this.id,
    required this.studentId,
    required this.classroomId,
    required this.lessonCompletionRate,
    required this.accuracyRate,
    required this.readingProgress,
    required this.speakingPracticeScore,
    required this.vocabularyGrowth,
    required this.weeklySummary,
    required this.monthlySummary,
    required this.syncState,
  });

  final String id;
  final String studentId;
  final String classroomId;
  final double lessonCompletionRate;
  final double accuracyRate;
  final double readingProgress;
  final double speakingPracticeScore;
  final double vocabularyGrowth;
  final String weeklySummary;
  final String monthlySummary;
  final SyncState syncState;
}

class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.message,
    required this.audience,
    required this.publishedAt,
    required this.classroomIds,
  });

  final String id;
  final String title;
  final String message;
  final String audience;
  final DateTime publishedAt;
  final List<String> classroomIds;
}

class RoleDefinition {
  const RoleDefinition({
    required this.role,
    required this.displayName,
    required this.permissions,
    required this.responsibilities,
  });

  final EducationRole role;
  final String displayName;
  final List<String> permissions;
  final List<String> responsibilities;
}
