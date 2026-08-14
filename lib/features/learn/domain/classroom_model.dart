import 'teacher_model.dart';

class ClassroomModel {
  const ClassroomModel({
    required this.id,
    required this.name,
    required this.teacherId,
    required this.studentIds,
    required this.lessonIds,
  });

  final String id;
  final String name;
  final String teacherId;
  final List<String> studentIds;
  final List<String> lessonIds;

  Map<String, Object> summaryForTeacher(TeacherModel teacher) {
    return {
      'classroomName': name,
      'studentCount': studentIds.length,
      'lessonCount': lessonIds.length,
      'canManage': teacher.role == 'teacher' || teacher.role == 'admin',
    };
  }
}
