import '../domain/game_model.dart';

class GameEngine {
  GameResultModel evaluateGame({
    required GameModel game,
    required bool completed,
    required int attempts,
    required double accuracy,
    required int streak,
  }) {
    if (!completed) {
      return GameResultModel(
        gameId: game.id,
        completed: false,
        xpAwarded: 0,
        starsAwarded: 0,
        coinsAwarded: 0,
        achievementsUnlocked: const [],
        levelProgress: 0.0,
      );
    }

    final accuracyBonus = accuracy >= 0.8 ? 8 : 0;
    final streakBonus = streak >= 3 ? 10 : 0;
    final attemptPenalty = attempts > 1 ? -2 : 0;

    final xpAwarded = game.baseXp + accuracyBonus + streakBonus + attemptPenalty;
    final starsAwarded = game.baseStars + (accuracy >= 0.95 ? 1 : 0);
    final coinsAwarded = 5 + (accuracy >= 0.9 ? 2 : 0);

    final achievementsUnlocked = <String>[];
    if (starsAwarded >= 2) {
      achievementsUnlocked.add('star-collector');
    }
    if (streak >= 4) {
      achievementsUnlocked.add('streak-master');
    }

    final levelProgress = (xpAwarded / (game.baseXp + 40)).clamp(0.0, 1.0);

    return GameResultModel(
      gameId: game.id,
      completed: true,
      xpAwarded: xpAwarded > 0 ? xpAwarded : game.baseXp,
      starsAwarded: starsAwarded,
      coinsAwarded: coinsAwarded,
      achievementsUnlocked: achievementsUnlocked,
      levelProgress: levelProgress,
    );
  }
}
