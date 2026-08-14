import '../domain/assignment_model.dart';

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
  });

  final String id;
  final String title;
  final String message;
  final String type;
}

class NotificationService {
  const NotificationService();

  NotificationModel createAssignmentNotification(AssignmentModel assignment) {
    return NotificationModel(
      id: 'notification-${assignment.id}',
      title: 'New assignment',
      message: 'A new assignment is ready: ${assignment.title}',
      type: 'assignment',
    );
  }
}
