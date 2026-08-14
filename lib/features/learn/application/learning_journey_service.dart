import '../domain/lesson.dart';
import '../domain/learning_world.dart';

class LearningJourneyService {
  const LearningJourneyService();

  List<LearningWorld> buildWorlds({
    required List<Lesson> lessons,
    required Set<String> completedLessonIds,
  }) {
    final worlds = <LearningWorld>[
      _world(
        id: 'world-vowels',
        title: 'स्वर',
        subtitle: 'Vowels',
        icon: 'अ',
        objectives: const ['Recognize simple vowels', 'Say each sound aloud', 'Trace the shapes'],
        requiredLessonIds: const ['vowel-a', 'vowel-aa', 'vowel-i', 'vowel-ee'],
        bossChallenge: 'Vowel Boss Challenge',
        certificateTitle: 'First Letter Explorer',
        theme: 'sunrise',
      ),
      _world(
        id: 'world-consonants',
        title: 'व्यञ्जन',
        subtitle: 'Consonants',
        icon: 'क',
        objectives: const ['Meet consonant sounds', 'Connect sounds to symbols', 'Build simple syllables'],
        requiredLessonIds: const ['consonant-ka', 'consonant-kha', 'consonant-ga'],
        bossChallenge: 'Consonant Challenge',
        certificateTitle: 'Sound Builder',
        theme: 'mountain',
      ),
      _world(
        id: 'world-matra',
        title: 'मात्रा',
        subtitle: 'Matras',
        icon: 'ा',
        objectives: const ['Learn matras', 'Blend sounds with letters', 'Practice rhythm'],
        requiredLessonIds: const ['matra-aa', 'matra-ee'],
        bossChallenge: 'Matra Melody',
        certificateTitle: 'Rhythm Reader',
        theme: 'river',
      ),
      _world(
        id: 'world-words',
        title: 'शब्द',
        subtitle: 'Words',
        icon: '📖',
        objectives: const ['Read simple words', 'Understand word families', 'Match pictures to words'],
        requiredLessonIds: const ['word-amma', 'word-kukur'],
        bossChallenge: 'Word Builder Boss',
        certificateTitle: 'Word Explorer',
        theme: 'forest',
      ),
      _world(
        id: 'world-sentences',
        title: 'वाक्य',
        subtitle: 'Sentences',
        icon: '💬',
        objectives: const ['Read short sentences', 'Build meaning', 'Speak with confidence'],
        requiredLessonIds: const ['sentence-1'],
        bossChallenge: 'Sentence Sprint',
        certificateTitle: 'Sentence Builder',
        theme: 'meadow',
      ),
      _world(
        id: 'world-stories',
        title: 'कथा',
        subtitle: 'Stories',
        icon: '📚',
        objectives: const ['Follow a simple story', 'Answer story questions', 'Retell key events'],
        requiredLessonIds: const ['story-1'],
        bossChallenge: 'Story Quest',
        certificateTitle: 'Story Listener',
        theme: 'starry',
      ),
      _world(
        id: 'world-culture',
        title: 'संस्कृति',
        subtitle: 'Culture',
        icon: '🎉',
        objectives: const ['Learn festivals', 'Explore traditions', 'Celebrate family values'],
        requiredLessonIds: const ['culture-dashain'],
        bossChallenge: 'Culture Explorer',
        certificateTitle: 'Culture Explorer',
        theme: 'celebration',
      ),
      _world(
        id: 'world-conversation',
        title: 'बोलचाल',
        subtitle: 'Conversation',
        icon: '🗣️',
        objectives: const ['Use greetings', 'Ask simple questions', 'Practice speaking'],
        requiredLessonIds: const ['conversation-greeting'],
        bossChallenge: 'Speaking Star',
        certificateTitle: 'Speaking Star',
        theme: 'village',
      ),
      _world(
        id: 'world-creative',
        title: 'सिर्जना',
        subtitle: 'Creative Expression',
        icon: '🎨',
        objectives: const ['Create simple drawings', 'Tell a story from memory', 'Share ideas in Nepali'],
        requiredLessonIds: const ['creative-1'],
        bossChallenge: 'Creative Spark',
        certificateTitle: 'Creative Creator',
        theme: 'sunset',
      ),
    ];

    final currentWorldIndex = _currentWorldIndex(worlds, completedLessonIds);

    return worlds.asMap().entries.map((entry) {
      final index = entry.key;
      final world = entry.value;
      final completed = _isWorldCompleted(world, completedLessonIds);
      final current = index == currentWorldIndex;

      if (completed) {
        return LearningWorld(
          id: world.id,
          title: world.title,
          subtitle: world.subtitle,
          icon: world.icon,
          objectives: world.objectives,
          requiredLessonIds: world.requiredLessonIds,
          bossChallenge: world.bossChallenge,
          certificateTitle: world.certificateTitle,
          status: LearningWorldStatus.completed,
          theme: world.theme,
        );
      }
      if (current) {
        return LearningWorld(
          id: world.id,
          title: world.title,
          subtitle: world.subtitle,
          icon: world.icon,
          objectives: world.objectives,
          requiredLessonIds: world.requiredLessonIds,
          bossChallenge: world.bossChallenge,
          certificateTitle: world.certificateTitle,
          status: LearningWorldStatus.current,
          theme: world.theme,
        );
      }
      final unlocked = index == 0 || _isPreviousWorldCompleted(worlds, index, completedLessonIds);
      return LearningWorld(
        id: world.id,
        title: world.title,
        subtitle: world.subtitle,
        icon: world.icon,
        objectives: world.objectives,
        requiredLessonIds: world.requiredLessonIds,
        bossChallenge: world.bossChallenge,
        certificateTitle: world.certificateTitle,
        status: unlocked ? LearningWorldStatus.unlocked : LearningWorldStatus.locked,
        theme: world.theme,
      );
    }).toList();
  }

  List<String> buildLessonFlowPhases() {
    return const [
      'Introduction',
      'Listen',
      'Watch',
      'Repeat',
      'Practice',
      'Play',
      'Quiz',
      'Reward',
      'Review',
      'Unlock Next Lesson',
    ];
  }

  int _currentWorldIndex(List<LearningWorld> worlds, Set<String> completedLessonIds) {
    for (var index = 0; index < worlds.length; index++) {
      final world = worlds[index];
      if (_isWorldCompleted(world, completedLessonIds)) {
        continue;
      }

      if (index == 0 || _isPreviousWorldCompleted(worlds, index, completedLessonIds)) {
        return index;
      }
    }

    return worlds.isEmpty ? 0 : worlds.length - 1;
  }

  bool _isPreviousWorldCompleted(List<LearningWorld> worlds, int index, Set<String> completedLessonIds) {
    if (index <= 0) {
      return true;
    }

    return _isWorldCompleted(worlds[index - 1], completedLessonIds);
  }

  bool _isWorldCompleted(LearningWorld world, Set<String> completedLessonIds) {
    if (world.requiredLessonIds.isEmpty) {
      return true;
    }

    return world.requiredLessonIds.every(completedLessonIds.contains);
  }

  LearningWorld _world({
    required String id,
    required String title,
    required String subtitle,
    required String icon,
    required List<String> objectives,
    required List<String> requiredLessonIds,
    required String bossChallenge,
    required String certificateTitle,
    required String theme,
  }) {
    return LearningWorld(
      id: id,
      title: title,
      subtitle: subtitle,
      icon: icon,
      objectives: objectives,
      requiredLessonIds: requiredLessonIds,
      bossChallenge: bossChallenge,
      certificateTitle: certificateTitle,
      status: LearningWorldStatus.locked,
      theme: theme,
    );
  }
}
