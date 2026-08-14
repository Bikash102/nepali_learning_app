class GameModel {
  const GameModel({
    required this.id,
    required this.title,
    required this.description,
    required this.levelId,
    required this.category,
    required this.learningObjective,
    required this.skillTag,
    required this.difficulty,
    required this.baseXp,
    required this.baseStars,
    required this.estimatedMinutes,
    required this.tags,
    this.icon = '🎮',
    this.isDailyChallenge = false,
    this.requiresVoice = false,
    this.requiresReading = false,
  });

  final String id;
  final String title;
  final String description;
  final String levelId;
  final String category;
  final String learningObjective;
  final String skillTag;
  final String difficulty;
  final int baseXp;
  final int baseStars;
  final int estimatedMinutes;
  final List<String> tags;
  final String icon;
  final bool isDailyChallenge;
  final bool requiresVoice;
  final bool requiresReading;
}

class GameResultModel {
  const GameResultModel({
    required this.gameId,
    required this.completed,
    required this.xpAwarded,
    required this.starsAwarded,
    required this.coinsAwarded,
    required this.achievementsUnlocked,
    required this.levelProgress,
  });

  final String gameId;
  final bool completed;
  final int xpAwarded;
  final int starsAwarded;
  final int coinsAwarded;
  final List<String> achievementsUnlocked;
  final double levelProgress;
}
