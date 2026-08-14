import '../data/daily_challenge_repository.dart';
import '../domain/daily_challenge.dart';
import '../domain/daily_challenge_progress.dart';

class DailyChallengeService {
  DailyChallengeService({DailyChallengeRepository? repository})
      : _repository = repository ?? DailyChallengeRepository();

  final DailyChallengeRepository _repository;

  Future<DailyChallenge?> getTodayChallenge() async {
    final progress = await _repository.getProgress();
    final completedIds = progress.completedChallengeIds.toSet();

    final challenges = <DailyChallenge>[
      const DailyChallenge(
        id: 'challenge-letters',
        title: 'Letter of the day',
        description: 'Say the letter out loud and smile!',
        icon: 'अ',
        xpReward: 15,
        lessonId: 'vowel-a',
      ),
      const DailyChallenge(
        id: 'challenge-words',
        title: 'Word practice',
        description: 'Try one new word with your grown-up.',
        icon: '🗣️',
        xpReward: 20,
        lessonId: 'vowel-a',
      ),
    ];

    return challenges.firstWhere(
      (challenge) => !completedIds.contains(challenge.id),
      orElse: () => challenges.first,
    );
  }

  Future<void> completeChallenge(String challengeId) async {
    final progress = await _repository.getProgress();
    final completed = progress.completedChallengeIds.toList();
    if (!completed.contains(challengeId)) {
      completed.add(challengeId);
    }

    final nextStreak = progress.completedChallengeIds.isEmpty ? 1 : progress.streak + 1;

    await _repository.saveProgress(
      DailyChallengeProgress(
        completedChallengeIds: completed,
        streak: nextStreak,
        lastCompletedAt: DateTime.now(),
      ),
    );
  }

  Future<DailyChallengeProgress> getProgress() async {
    return _repository.getProgress();
  }
}
