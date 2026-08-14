import '../domain/education_platform_models.dart';
import '../domain/education_platform_repository.dart';

class EducationPlatformRepositoryImpl implements EducationPlatformRepositoryContract {
  @override
  List<RoleDefinition> getRoleDefinitions() {
    return const [
      RoleDefinition(
        role: EducationRole.teacher,
        displayName: 'Teacher',
        permissions: ['viewClassroom', 'assignLessons', 'viewProgress', 'createAssignments'],
        responsibilities: ['Guide students', 'Assign curriculum', 'Review progress'],
      ),
      RoleDefinition(
        role: EducationRole.schoolAdministrator,
        displayName: 'School Administrator',
        permissions: ['manageTeachers', 'manageClassrooms', 'viewReports'],
        responsibilities: ['Coordinate school programs', 'Review classroom health'],
      ),
    ];
  }

  @override
  List<School> getSchools() {
    return const [
      School(
        id: 'school-1',
        name: 'Shree Janajyoti School',
        type: 'Primary',
        location: 'Kathmandu',
        programs: ['Nepali language', 'Culture learning'],
      ),
    ];
  }

  @override
  List<Classroom> getClassrooms() {
    return const [
      Classroom(
        id: 'class-room-1',
        name: 'Grade 1 Nepali',
        schoolId: 'school-1',
        teacherId: 'teacher-1',
        studentIds: ['student-1', 'student-2'],
        courseId: 'course-1',
        schedulePattern: 'Daily practice',
        isActive: true,
      ),
    ];
  }

  @override
  List<Teacher> getTeachers() {
    return const [
      Teacher(
        id: 'teacher-1',
        name: 'Ms. Sita',
        email: 'sita@example.org',
        managedClassroomIds: ['class-room-1'],
        specialties: ['Alphabet', 'Speaking practice', 'Culture'],
      ),
    ];
  }

  @override
  List<Student> getStudents() {
    return const [
      Student(
        id: 'student-1',
        name: 'Aarav',
        gradeLevel: 'Grade 1',
        parentId: 'parent-1',
        classroomIds: ['class-room-1'],
        currentGoals: ['Learn vowels', 'Practice pronunciation'],
        isActive: true,
      ),
      Student(
        id: 'student-2',
        name: 'Nisha',
        gradeLevel: 'Grade 1',
        parentId: 'parent-2',
        classroomIds: ['class-room-1'],
        currentGoals: ['Learn words', 'Enjoy stories'],
        isActive: true,
      ),
    ];
  }

  @override
  List<Course> getCourses() {
    return const [
      Course(
        id: 'course-1',
        title: 'Nepali Foundations',
        gradeLevel: 'Grade 1',
        lessonIds: ['vowel-a', 'vowel-aa', 'story-1'],
        skillAreas: ['Alphabet', 'Vocabulary', 'Speaking'],
        isActive: true,
      ),
    ];
  }

  @override
  List<Assignment> getAssignments() {
    return [
      Assignment(
        id: 'assignment-1',
        title: 'Alphabet practice',
        classroomId: 'class-room-1',
        dueDate: DateTime(2026, 8, 10),
        requiredLessons: ['vowel-a', 'vowel-aa'],
        requiredScore: 0.75,
        xpReward: 50,
        status: AssignmentStatus.pending,
        teacherComment: 'Practice together and celebrate progress.',
        syncState: SyncState.synced,
      ),
    ];
  }

  @override
  List<LessonSchedule> getLessonSchedules() {
    return [
      LessonSchedule(
        id: 'schedule-1',
        classroomId: 'class-room-1',
        lessonId: 'vowel-a',
        scheduledFor: DateTime(2026, 8, 8, 10),
        mode: 'guided',
        notes: 'Focus on pronunciation',
      ),
    ];
  }

  @override
  List<Attendance> getAttendances() {
    return [
      Attendance(studentId: 'student-1', classroomId: 'class-room-1', date: DateTime(2026, 8, 1), status: 'present', notes: 'Ready to learn'),
    ];
  }

  @override
  List<ProgressReport> getReports() {
    return [
      ProgressReport(
        id: 'report-1',
        studentId: 'student-1',
        classroomId: 'class-room-1',
        lessonCompletionRate: 0.8,
        accuracyRate: 0.72,
        readingProgress: 0.65,
        speakingPracticeScore: 0.7,
        vocabularyGrowth: 0.78,
        weeklySummary: 'Completed 4 lessons and practiced pronunciation twice.',
        monthlySummary: 'Showing steady improvement in vowels and words.',
        syncState: SyncState.synced,
      ),
    ];
  }

  @override
  List<Announcement> getAnnouncements() {
    return [
      Announcement(
        id: 'announcement-1',
        title: 'Festival week',
        message: 'Explore Nepali festivals and family traditions this week.',
        audience: 'all',
        publishedAt: DateTime(2026, 8, 2),
        classroomIds: ['class-room-1'],
      ),
    ];
  }
}
