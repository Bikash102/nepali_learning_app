import 'lesson.dart';

class LearningPathNode {
  const LearningPathNode({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    required this.reward,
    required this.estimatedMinutes,
    this.lesson,
    this.status = LearningPathNodeStatus.unlocked,
    this.theme = 'forest',
    this.rating = 0,
  });

  final String id;
  final LearningPathNodeType type;
  final String title;
  final String description;
  final String icon;
  final String reward;
  final int estimatedMinutes;
  final Lesson? lesson;
  final LearningPathNodeStatus status;
  final String theme;
  final int rating;
}

enum LearningPathNodeType {
  lesson,
  checkpoint,
  review,
  challenge,
  moduleCompletion,
}

enum LearningPathNodeStatus {
  completed,
  current,
  unlocked,
  locked,
  review,
  bonus,
  challenge,
}
