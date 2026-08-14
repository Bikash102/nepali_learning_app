class AssignmentModel {
  const AssignmentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.classroomId,
    required this.dueDate,
    required this.lessonIds,
    required this.assignedTo,
  });

  final String id;
  final String title;
  final String description;
  final String classroomId;
  final DateTime dueDate;
  final List<String> lessonIds;
  final List<String> assignedTo;
}
