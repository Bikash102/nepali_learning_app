import 'education_platform_models.dart';

abstract class EducationPlatformRepositoryContract {
  List<RoleDefinition> getRoleDefinitions();
  List<School> getSchools();
  List<Classroom> getClassrooms();
  List<Teacher> getTeachers();
  List<Student> getStudents();
  List<Course> getCourses();
  List<Assignment> getAssignments();
  List<LessonSchedule> getLessonSchedules();
  List<Attendance> getAttendances();
  List<ProgressReport> getReports();
  List<Announcement> getAnnouncements();
}
