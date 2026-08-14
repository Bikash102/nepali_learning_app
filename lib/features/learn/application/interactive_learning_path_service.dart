import '../data/content_repository.dart';
import '../domain/lesson.dart';
import '../domain/learning_path_node.dart';
import '../domain/milestone_experience.dart';

class InteractiveLearningPathService {
  InteractiveLearningPathService({ContentRepository? contentRepository})
    : _contentRepository = contentRepository ?? ContentRepository();

  final ContentRepository _contentRepository;

  List<LearningPathNode> buildPath({required Set<String> completedLessonIds}) {
    final lessons = _contentRepository.getAllLessons();
    final lessonNodes = <LearningPathNode>[];

    for (final lesson in lessons) {
      final isCompleted = completedLessonIds.contains(lesson.id);
      final isUnlocked = _isLessonUnlocked(lesson, completedLessonIds);
      LearningPathNodeStatus status;

      if (isCompleted) {
        status = LearningPathNodeStatus.completed;
      } else if (isUnlocked && lesson.id == _nextLessonId(lessons, completedLessonIds)) {
        status = LearningPathNodeStatus.current;
      } else if (isUnlocked) {
        status = LearningPathNodeStatus.unlocked;
      } else {
        status = LearningPathNodeStatus.locked;
      }

      lessonNodes.add(
        LearningPathNode(
          id: lesson.id,
          type: LearningPathNodeType.lesson,
          title: lesson.title,
          description: lesson.description,
          icon: lesson.icon,
          reward: lesson.reward,
          estimatedMinutes: lesson.estimatedMinutes,
          lesson: lesson,
          status: status,
          theme: _themeForLesson(lesson),
          rating: _ratingForLesson(lesson),
        ),
      );
    }

    final checkpoints = <LearningPathNode>[
      const LearningPathNode(
        id: 'checkpoint-1',
        type: LearningPathNodeType.checkpoint,
        title: 'Checkpoint',
        description: 'Quiz time to celebrate your progress.',
        icon: '🧠',
        reward: '+20 XP',
        estimatedMinutes: 6,
        status: LearningPathNodeStatus.challenge,
        theme: 'forest',
      ),
      const LearningPathNode(
        id: 'review-1',
        type: LearningPathNodeType.review,
        title: 'Review',
        description: 'Replay the best parts and make them stick.',
        icon: '🔁',
        reward: '+10 XP',
        estimatedMinutes: 5,
        status: LearningPathNodeStatus.review,
        theme: 'forest',
      ),
      const LearningPathNode(
        id: 'challenge-1',
        type: LearningPathNodeType.challenge,
        title: 'Mini Challenge',
        description: 'Try a friendly challenge and earn a bonus.',
        icon: '⚡',
        reward: '+15 XP',
        estimatedMinutes: 7,
        status: LearningPathNodeStatus.challenge,
        theme: 'forest',
      ),
      const LearningPathNode(
        id: 'module-complete',
        type: LearningPathNodeType.moduleCompletion,
        title: 'Module Complete',
        description: 'You have finished the learning module.',
        icon: '🏁',
        reward: 'Badge unlocked',
        estimatedMinutes: 3,
        status: LearningPathNodeStatus.bonus,
        theme: 'forest',
      ),
    ];

    return [...lessonNodes, ...checkpoints];
  }

  MilestoneExperience buildMilestoneExperience(LearningPathNode node) {
    switch (node.type) {
      case LearningPathNodeType.checkpoint:
        return MilestoneExperience(
          title: 'Checkpoint: ${node.title}',
          prompt: 'Say the secret word out loud and celebrate your progress.',
          reward: node.reward,
          options: const ['नमस्ते', 'साथी', 'धन्यवाद', 'अलि'],
          icon: '🧠',
        );
      case LearningPathNodeType.review:
        return MilestoneExperience(
          title: 'Review: ${node.title}',
          prompt: 'Pick the word you want to practice again.',
          reward: node.reward,
          options: const ['आमा', 'कुकुर', 'रातो', 'माछा'],
          icon: '🔁',
        );
      case LearningPathNodeType.challenge:
        return MilestoneExperience(
          title: 'Mini Challenge: ${node.title}',
          prompt: 'Choose the best answer and earn a bonus.',
          reward: node.reward,
          options: const ['१', '२', '३', '४'],
          icon: '⚡',
        );
      case LearningPathNodeType.moduleCompletion:
        return MilestoneExperience(
          title: 'Module Complete',
          prompt: 'You finished this learning module. Celebrate with a clap!',
          reward: node.reward,
          options: const ['🎉', '👏', '⭐', '🌈'],
          icon: '🏁',
        );
      case LearningPathNodeType.lesson:
        return MilestoneExperience(
          title: node.title,
          prompt: 'Ready for your next lesson?',
          reward: node.reward,
          options: const ['Start', 'Review', 'Listen', 'Practice'],
          icon: node.icon,
        );
    }
  }

  bool _isLessonUnlocked(Lesson lesson, Set<String> completedLessonIds) {
    final prerequisite = lesson.prerequisiteLessonId;
    if (prerequisite == null || prerequisite.isEmpty) {
      return true;
    }
    return completedLessonIds.contains(prerequisite);
  }

  String? _nextLessonId(List<Lesson> lessons, Set<String> completedLessonIds) {
    for (final lesson in lessons) {
      if (!completedLessonIds.contains(lesson.id) && _isLessonUnlocked(lesson, completedLessonIds)) {
        return lesson.id;
      }
    }
    return null;
  }

  String _themeForLesson(Lesson lesson) {
    if (lesson.category == 'consonants') {
      return 'mountain';
    }
    if (lesson.category == 'numbers') {
      return 'valley';
    }
    if (lesson.category == 'words') {
      return 'river';
    }
    if (lesson.category == 'conversation') {
      return 'village';
    }
    if (lesson.category == 'culture') {
      return 'castle';
    }
    return 'forest';
  }

  int _ratingForLesson(Lesson lesson) {
    if (lesson.estimatedMinutes <= 6) {
      return 3;
    }
    if (lesson.estimatedMinutes <= 8) {
      return 4;
    }
    return 5;
  }
}
