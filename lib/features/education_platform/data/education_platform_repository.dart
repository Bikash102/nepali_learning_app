import '../domain/education_platform_models.dart';
import '../domain/education_platform_repository.dart';

class EducationPlatformRepository implements EducationPlatformRepositoryContract {
  @override
  List<RoleDefinition> getRoleDefinitions() {
    return const [
      RoleDefinition(
        role: EducationRole.student,
        displayName: 'Student',
        permissions: ['Learn lessons', 'Practice speaking', 'View personal progress'],
        responsibilities: ['Complete assignments', 'Attend lessons'],
      ),
      RoleDefinition(
        role: EducationRole.parent,
        displayName: 'Parent',
        permissions: ['View student progress', 'Receive updates', 'Support offline practice'],
        responsibilities: ['Encourage practice', 'Monitor completion'],
      ),
      RoleDefinition(
        role: EducationRole.teacher,
        displayName: 'Teacher',
        permissions: ['Create classroom', 'Invite students', 'Assign lessons', 'Review pronunciation practice'],
        responsibilities: ['Monitor progress', 'Track completion', 'Send encouragement', 'Recommend review lessons'],
      ),
      RoleDefinition(
        role: EducationRole.schoolAdministrator,
        displayName: 'School Administrator',
        permissions: ['Manage schools', 'Review reports', 'Support bulk student management'],
        responsibilities: ['Oversee school operations', 'Coordinate schedules'],
      ),
      RoleDefinition(
        role: EducationRole.contentAuthor,
        displayName: 'Content Author',
        permissions: ['Create lesson sequences', 'Package story packs', 'Publish cultural modules'],
        responsibilities: ['Design curriculum', 'Maintain quality'],
      ),
      RoleDefinition(
        role: EducationRole.platformAdministrator,
        displayName: 'Platform Administrator',
        permissions: ['Manage roles', 'Review platform analytics', 'Configure school onboarding'],
        responsibilities: ['Support rollout', 'Maintain integrations'],
      ),
      RoleDefinition(
        role: EducationRole.futureAiTutor,
        displayName: 'Future AI Tutor',
        permissions: ['Personalize review', 'Recommend next steps', 'Coach pronunciation'],
        responsibilities: ['Adapt teaching', 'Guide practice'],
      ),
    ];
  }

  @override
  List<School> getSchools() {
    return const [
      School(
        id: 'school-1',
        name: 'Shree Janata Nepali School',
        type: 'Weekend School',
        location: 'Kathmandu',
        programs: ['Reading', 'Speaking', 'Culture'],
      ),
    ];
  }

  @override
  List<Classroom> getClassrooms() {
    return const [
      Classroom(
        id: 'classroom-1',
        name: 'Beginner Nepali A',
        schoolId: 'school-1',
        teacherId: 'teacher-1',
        studentIds: ['student-1', 'student-2'],
        courseId: 'course-1',
        schedulePattern: 'Saturday mornings',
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
        email: 'sita@example.com',
        managedClassroomIds: ['classroom-1'],
        specialties: ['Pronunciation', 'Storytelling'],
      ),
    ];
  }

  @override
  List<Student> getStudents() {
    return const [
      Student(
        id: 'student-1',
        name: 'Aarav',
        gradeLevel: 'Grade 2',
        parentId: 'parent-1',
        classroomIds: ['classroom-1'],
        currentGoals: ['Read 10 words', 'Practice greetings'],
        isActive: true,
      ),
    ];
  }

  @override
  List<Course> getCourses() {
    return const [
      Course(
        id: 'course-1',
        title: 'Beginner Nepali Language',
        gradeLevel: 'Grade 2',
        lessonIds: ['lesson-1', 'lesson-2', 'lesson-3'],
        skillAreas: ['Reading', 'Speaking', 'Vocabulary'],
        isActive: true,
      ),
    ];
  }

  @override
  List<Assignment> getAssignments() {
    return [
      Assignment(
        id: 'assignment-1',
        title: 'Greeting practice',
        classroomId: 'classroom-1',
        dueDate: DateTime(2026, 8, 3),
        requiredLessons: ['lesson-1', 'lesson-2'],
        requiredScore: 80,
        xpReward: 120,
        status: AssignmentStatus.pending,
        teacherComment: null,
        syncState: SyncState.pending,
      ),
    ];
  }

  @override
  List<LessonSchedule> getLessonSchedules() {
    return [
      LessonSchedule(
        id: 'schedule-1',
        classroomId: 'classroom-1',
        lessonId: 'lesson-1',
        scheduledFor: DateTime(2026, 7, 31, 10),
        mode: 'Live class',
        notes: 'Focus on pronunciation and greetings.',
      ),
    ];
  }

  @override
  List<Attendance> getAttendances() {
    return [
      Attendance(
        studentId: 'student-1',
        classroomId: 'classroom-1',
        date: DateTime(2026, 7, 25),
        status: 'Present',
        notes: 'Ready for speaking practice.',
      ),
    ];
  }

  @override
  List<ProgressReport> getReports() {
    return [
      ProgressReport(
        id: 'report-1',
        studentId: 'student-1',
        classroomId: 'classroom-1',
        lessonCompletionRate: 0.82,
        accuracyRate: 0.78,
        readingProgress: 0.74,
        speakingPracticeScore: 0.8,
        vocabularyGrowth: 0.65,
        weeklySummary: 'Completed two lessons and improved confidence.',
        monthlySummary: 'Steady growth in reading and pronunciation.',
        syncState: SyncState.pending,
      ),
    ];
  }

  @override
  List<Announcement> getAnnouncements() {
    return [
      Announcement(
        id: 'announcement-1',
        title: 'Weekend reading challenge',
        message: 'Please review greetings and family words before class.',
        audience: 'Parents and Students',
        publishedAt: DateTime(2026, 7, 24),
        classroomIds: ['classroom-1'],
      ),
    ];
  }
}
