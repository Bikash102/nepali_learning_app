import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/progress_use_case.dart';
import 'package:nepali_learning_app/features/learn/data/progress_repository.dart';
import 'package:nepali_learning_app/features/rewards/application/achievement_service.dart';
import 'package:nepali_learning_app/features/rewards/data/achievement_repository.dart';
import 'package:nepali_learning_app/features/rewards/domain/achievement.dart';

class _InMemoryAchievementRepository extends AchievementRepository {
  final List<Achievement> _achievements = <Achievement>[];
  final Map<String, int> _counters = <String, int>{};

  @override
  Future<List<Achievement>> getAchievements() async => List<Achievement>.from(_achievements);

  @override
  Future<void> saveAchievements(List<Achievement> achievements) async {
    _achievements
      ..clear()
      ..addAll(achievements);
  }

  @override
  Future<void> clearAchievements() async {
    _achievements.clear();
    _counters.clear();
  }

  @override
  Future<int> getCounter(String key) async => _counters[key] ?? 0;

  @override
  Future<void> saveCounter(String key, int value) async {
    _counters[key] = value;
  }
}

void main() {
  test('unlocks the first lesson achievement after the first lesson is completed', () async {
    final repository = _InMemoryAchievementRepository();
    final progressUseCase = ProgressUseCase(repository: InMemoryProgressRepository());
    final service = AchievementService(
      repository: repository,
      progressUseCase: progressUseCase,
      contentRepository: null,
    );

    await progressUseCase.markLessonCompleted('vowel-a');
    final achievements = await service.recordLessonCompleted();

    final firstLesson = achievements.firstWhere((achievement) => achievement.id == 'first-lesson-complete');
    expect(firstLesson.status, 'unlocked');
    expect(firstLesson.progress, 1);
  });

  test('tracks progress for locked achievements', () async {
    final repository = _InMemoryAchievementRepository();
    final progressUseCase = ProgressUseCase(repository: InMemoryProgressRepository());
    final service = AchievementService(
      repository: repository,
      progressUseCase: progressUseCase,
      contentRepository: null,
    );

    await progressUseCase.markLessonCompleted('vowel-a');
    final achievements = await service.recordLessonCompleted();
    final alphabetExplorer = achievements.firstWhere((achievement) => achievement.id == 'alphabet-explorer');

    expect(alphabetExplorer.status, 'locked');
    expect(alphabetExplorer.progress, 1);
  });

  test('records pronunciation practice progress for practice achievements', () async {
    final repository = _InMemoryAchievementRepository();
    final progressUseCase = ProgressUseCase(repository: InMemoryProgressRepository());
    final service = AchievementService(
      repository: repository,
      progressUseCase: progressUseCase,
      contentRepository: null,
    );

    final achievements = await service.recordPronunciationPractice();
    final firstRecording = achievements.firstWhere((achievement) => achievement.id == 'first-recording');
    final speakingStar = achievements.firstWhere((achievement) => achievement.id == 'speaking-star');

    expect(firstRecording.status, 'unlocked');
    expect(speakingStar.progress, 1);
  });

  test('persists achievements across refreshes', () async {
    final repository = _InMemoryAchievementRepository();
    final progressUseCase = ProgressUseCase(repository: InMemoryProgressRepository());
    final service = AchievementService(
      repository: repository,
      progressUseCase: progressUseCase,
      contentRepository: null,
    );

    await progressUseCase.markLessonCompleted('vowel-a');
    await service.recordLessonCompleted();
    final reloaded = await service.getAchievements();

    final firstLesson = reloaded.firstWhere((achievement) => achievement.id == 'first-lesson-complete');
    expect(firstLesson.status, 'unlocked');
  });
}
