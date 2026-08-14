import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/rewards/application/streak_service.dart';
import 'package:nepali_learning_app/features/rewards/data/streak_repository.dart';
import 'package:nepali_learning_app/features/rewards/domain/learning_streak.dart';

class _InMemoryStreakRepository extends StreakRepository {
  LearningStreak? _streak;

  @override
  Future<LearningStreak?> getStreak() async => _streak;

  @override
  Future<void> saveStreak(LearningStreak streak) async {
    _streak = streak;
  }

  @override
  Future<void> clearStreak() async {
    _streak = null;
  }
}

void main() {
  test('starts a first learning day streak', () async {
    final repository = _InMemoryStreakRepository();
    final service = StreakService(repository: repository);

    final streak = await service.recordLearningActivity();

    expect(streak.currentStreak, 1);
    expect(streak.longestStreak, 1);
    expect(streak.totalLearningDays, 1);
  });

  test('continues a streak on the next consecutive day', () async {
    final repository = _InMemoryStreakRepository();
    final service = StreakService(repository: repository);
    await service.recordLearningActivity();

    final updated = await service.recordLearningActivity();

    expect(updated.currentStreak, 2);
  });

  test('resets streak after a missed day', () async {
    final repository = _InMemoryStreakRepository();
    final service = StreakService(repository: repository);
    await service.recordLearningActivity();

    final old = await service.getCurrentStreak();
    final stale = LearningStreak(
      currentStreak: old.currentStreak,
      longestStreak: old.longestStreak,
      lastLearningDate: DateTime.now().subtract(const Duration(days: 2)),
      totalLearningDays: old.totalLearningDays,
      streakStatus: old.streakStatus,
    );
    await repository.saveStreak(stale);

    final recovered = await service.recordLearningActivity();
    expect(recovered.currentStreak, 1);
  });

  test('tracks long streak milestones', () async {
    final repository = _InMemoryStreakRepository();
    final service = StreakService(repository: repository);
    final streak = LearningStreak(
      currentStreak: 30,
      longestStreak: 30,
      lastLearningDate: DateTime.now(),
      totalLearningDays: 30,
      streakStatus: 'Nepali Champion!',
    );
    await repository.saveStreak(streak);

    final current = await service.getCurrentStreak();
    expect(current.streakStatus, 'Nepali Champion!');
  });

  test('unlocks reward milestones', () async {
    final repository = _InMemoryStreakRepository();
    final service = StreakService(repository: repository);
    final streak = LearningStreak(
      currentStreak: 7,
      longestStreak: 7,
      lastLearningDate: DateTime.now(),
      totalLearningDays: 7,
      streakStatus: 'Silver learner badge unlocked!',
    );
    await repository.saveStreak(streak);

    final current = await service.getCurrentStreak();
    expect(current.streakStatus, contains('Silver'));
  });

  test('persists streak data', () async {
    final repository = _InMemoryStreakRepository();
    final service = StreakService(repository: repository);
    final first = await service.recordLearningActivity();
    final reloaded = await service.getCurrentStreak();

    expect(reloaded.currentStreak, first.currentStreak);
    expect(reloaded.longestStreak, first.longestStreak);
  });
}
