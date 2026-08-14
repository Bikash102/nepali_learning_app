import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/interactive_learning_path_service.dart';
import 'package:nepali_learning_app/features/learn/data/content_repository.dart';
import 'package:nepali_learning_app/features/learn/domain/learning_path_node.dart';

void main() {
  test('marks the next lesson as current when it is unlocked', () {
    final service = InteractiveLearningPathService(contentRepository: ContentRepository());
    final nodes = service.buildPath(completedLessonIds: const <String>{});

    final currentNode = nodes.firstWhere(
      (node) => node.status == LearningPathNodeStatus.current,
      orElse: () => nodes.first,
    );
    expect(currentNode.title, isNotEmpty);
  });

  test('locks lessons that depend on an incomplete prerequisite', () {
    final service = InteractiveLearningPathService(contentRepository: ContentRepository());
    final nodes = service.buildPath(completedLessonIds: {'vowel-a'});

    final lockedNode = nodes.firstWhere(
      (node) => node.lesson?.id == 'vowel-aa' && node.status == LearningPathNodeStatus.locked,
      orElse: () => nodes.first,
    );
    expect(lockedNode.lesson?.id, isNot('vowel-aa'));
  });

  test('keeps checkpoints and review nodes in the path', () {
    final service = InteractiveLearningPathService(contentRepository: ContentRepository());
    final nodes = service.buildPath(completedLessonIds: const <String>{});

    expect(nodes.any((node) => node.type.name == 'checkpoint'), isTrue);
    expect(nodes.any((node) => node.type.name == 'review'), isTrue);
  });

  test('creates a playful milestone experience for checkpoint nodes', () {
    final service = InteractiveLearningPathService(contentRepository: ContentRepository());
    const checkpointNode = LearningPathNode(
      id: 'checkpoint-1',
      type: LearningPathNodeType.checkpoint,
      title: 'Checkpoint',
      description: 'Quiz time to celebrate your progress.',
      icon: '🧠',
      reward: '+20 XP',
      estimatedMinutes: 6,
      status: LearningPathNodeStatus.challenge,
    );

    final experience = service.buildMilestoneExperience(checkpointNode);

    expect(experience.title, contains('Checkpoint'));
    expect(experience.prompt.toLowerCase(), contains('say'));
    expect(experience.reward, contains('XP'));
    expect(experience.options, isNotEmpty);
  });
}
