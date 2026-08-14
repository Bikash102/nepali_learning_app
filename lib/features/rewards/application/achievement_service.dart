import '../../../core/analytics/analytics_service.dart';
import '../../../core/beta/beta_config.dart';
import '../../learn/application/progress_use_case.dart';
import '../../learn/data/content_repository.dart';
import '../data/achievement_repository.dart';
import '../domain/achievement.dart';

class AchievementService {
  AchievementService({
    AchievementRepository? repository,
    ProgressUseCase? progressUseCase,
    ContentRepositoryContract? contentRepository,
  }) : _repository = repository ?? AchievementRepository(),
       _progressUseCase = progressUseCase ?? ProgressUseCase();

  final AchievementRepository _repository;
  final ProgressUseCase _progressUseCase;
  final AnalyticsService _analyticsService = AnalyticsService(
    consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
    betaConfig: const BetaConfig(verboseLogging: true),
  );

  Future<List<Achievement>> getAchievements() async {
    final stored = await _repository.getAchievements();
    if (stored.isNotEmpty) {
      return stored;
    }

    final initialAchievements = _seedAchievements();
    await _repository.saveAchievements(initialAchievements);
    return initialAchievements;
  }

  Future<List<Achievement>> recordLessonCompleted() async {
    final progressItems = await _progressUseCase.getAllProgress();
    final completedCount = progressItems.where((item) => item.completed).length;
    final achievements = await _syncAchievements(
      completedCount: completedCount,
      practiceCount: await _repository.getCounter('practice'),
      streakCount: await _repository.getCounter('streak'),
      lessonCount: completedCount,
    );
    await _repository.saveAchievements(achievements);
    await _analyticsService.trackEvent('RewardEarned', properties: {'type': 'lesson'});
    return achievements;
  }

  Future<List<Achievement>> recordPronunciationPractice() async {
    final practiceCount = (await _repository.getCounter('practice')) + 1;
    await _repository.saveCounter('practice', practiceCount);
    final progressItems = await _progressUseCase.getAllProgress();
    final completedCount = progressItems.where((item) => item.completed).length;
    final achievements = await _syncAchievements(
      completedCount: completedCount,
      practiceCount: practiceCount,
      streakCount: await _repository.getCounter('streak'),
      lessonCount: completedCount,
    );
    await _repository.saveAchievements(achievements);
    await _analyticsService.trackEvent('RewardEarned', properties: {'type': 'pronunciation'});
    return achievements;
  }

  Future<List<Achievement>> recordStreakEvent(int streak) async {
    await _repository.saveCounter('streak', streak);
    final progressItems = await _progressUseCase.getAllProgress();
    final completedCount = progressItems.where((item) => item.completed).length;
    final achievements = await _syncAchievements(
      completedCount: completedCount,
      practiceCount: await _repository.getCounter('practice'),
      streakCount: streak,
      lessonCount: completedCount,
    );
    await _repository.saveAchievements(achievements);
    return achievements;
  }

  Future<List<Achievement>> refreshFromProgress() async {
    final progressItems = await _progressUseCase.getAllProgress();
    final completedCount = progressItems.where((item) => item.completed).length;
    final achievements = await _syncAchievements(
      completedCount: completedCount,
      practiceCount: await _repository.getCounter('practice'),
      streakCount: await _repository.getCounter('streak'),
      lessonCount: completedCount,
    );
    await _repository.saveAchievements(achievements);
    return achievements;
  }

  Future<List<Achievement>> _syncAchievements({
    required int completedCount,
    required int practiceCount,
    required int streakCount,
    required int lessonCount,
  }) async {
    final stored = await _repository.getAchievements();
    final achievements = stored.isEmpty ? _seedAchievements() : List<Achievement>.from(stored);

    final updated = <Achievement>[];
    for (final achievement in achievements) {
      int progress = achievement.progress;
      String status = achievement.status;
      DateTime? unlockedDate = achievement.unlockedDate;

      switch (achievement.id) {
        case 'first-lesson-complete':
          progress = completedCount > 0 ? 1 : 0;
          if (completedCount > 0) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          } else {
            status = 'locked';
          }
          break;
        case 'first-vowel-learned':
          progress = completedCount > 0 ? 1 : 0;
          if (completedCount > 0) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case 'first-word-learned':
          progress = completedCount > 1 ? 2 : completedCount;
          if (completedCount > 1) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case 'alphabet-explorer':
          progress = completedCount;
          if (completedCount >= 3) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case '100-words-mastered':
          progress = completedCount > 0 ? 1 : 0;
          if (completedCount >= 5) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case 'first-recording':
          progress = practiceCount > 0 ? 1 : 0;
          if (practiceCount > 0) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case 'speaking-star':
          progress = practiceCount;
          if (practiceCount >= 3) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case 'pronunciation-explorer':
          progress = practiceCount;
          if (practiceCount >= 5) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case '3-day-streak':
          progress = streakCount;
          if (streakCount >= 3) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case '7-day-streak':
          progress = streakCount;
          if (streakCount >= 7) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case '30-day-streak':
          progress = streakCount;
          if (streakCount >= 30) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case 'festival-explorer':
          progress = lessonCount > 0 ? 1 : 0;
          if (lessonCount >= 2) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
        case 'nepali-culture-learner':
          progress = lessonCount > 0 ? 1 : 0;
          if (lessonCount >= 4) {
            status = 'unlocked';
            unlockedDate ??= DateTime.now();
          }
          break;
      }

      updated.add(
        Achievement(
          id: achievement.id,
          title: achievement.title,
          description: achievement.description,
          icon: achievement.icon,
          category: achievement.category,
          requirement: achievement.requirement,
          progress: progress,
          unlockedDate: unlockedDate,
          status: status,
        ),
      );
    }

    return updated;
  }

  List<Achievement> _seedAchievements() {
    return const [
      Achievement(
        id: 'first-lesson-complete',
        title: 'First Lesson Complete',
        description: 'You learned your first Nepali lesson.',
        icon: '🎉',
        category: 'learning',
        requirement: 'Complete 1 lesson',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'first-vowel-learned',
        title: 'First Vowel Learned',
        description: 'You met your first Nepali vowel.',
        icon: 'अ',
        category: 'learning',
        requirement: 'Complete a vowel lesson',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'first-word-learned',
        title: 'First Word Learned',
        description: 'You learned your first Nepali word.',
        icon: '🗣️',
        category: 'learning',
        requirement: 'Complete 2 lessons',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'alphabet-explorer',
        title: 'Alphabet Explorer',
        description: 'You explored the Nepali alphabet with curiosity.',
        icon: '🔤',
        category: 'learning',
        requirement: 'Complete 3 lessons',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: '100-words-mastered',
        title: '100 Words Mastered',
        description: 'You are building a growing Nepali word bank.',
        icon: '📚',
        category: 'learning',
        requirement: 'Complete 5 lessons',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'first-recording',
        title: 'First Recording',
        description: 'You shared your first pronunciation recording.',
        icon: '🎤',
        category: 'practice',
        requirement: 'Record once',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'speaking-star',
        title: 'Speaking Star',
        description: 'You have practiced speaking with confidence.',
        icon: '✨',
        category: 'practice',
        requirement: 'Record 3 times',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'pronunciation-explorer',
        title: 'Pronunciation Explorer',
        description: 'You are exploring the sounds of Nepali.',
        icon: '🗣️',
        category: 'practice',
        requirement: 'Record 5 times',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: '3-day-streak',
        title: '3 Day Streak',
        description: 'You kept learning for 3 days.',
        icon: '🔥',
        category: 'consistency',
        requirement: 'Reach a 3-day streak',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: '7-day-streak',
        title: '7 Day Streak',
        description: 'You kept learning for 7 days.',
        icon: '🌟',
        category: 'consistency',
        requirement: 'Reach a 7-day streak',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: '30-day-streak',
        title: '30 Day Streak',
        description: 'You became a daily learning champion.',
        icon: '🏆',
        category: 'consistency',
        requirement: 'Reach a 30-day streak',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'festival-explorer',
        title: 'Festival Explorer',
        description: 'You explored cultural learning moments.',
        icon: '🎊',
        category: 'culture',
        requirement: 'Complete 2 cultural lessons',
        progress: 0,
        status: 'locked',
      ),
      Achievement(
        id: 'nepali-culture-learner',
        title: 'Nepali Culture Learner',
        description: 'You are growing into a Nepali culture explorer.',
        icon: '🏔️',
        category: 'culture',
        requirement: 'Complete 4 cultural lessons',
        progress: 0,
        status: 'locked',
      ),
    ];
  }
}
