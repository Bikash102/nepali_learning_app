import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/domain/game_model.dart';
import 'package:nepali_learning_app/features/learn/application/game_engine.dart';

void main() {
  group('Game engine', () {
    test('awards XP and stars for a successful game session', () {
      final game = GameModel(
        id: 'letter-matching',
        title: 'Letter Matching',
        description: 'Match the letter to the picture.',
        levelId: 'level-1',
        category: 'letter',
        learningObjective: 'Recognize क',
        skillTag: 'recognition',
        difficulty: 'beginner',
        baseXp: 20,
        baseStars: 1,
        estimatedMinutes: 4,
        tags: const ['letter', 'matching'],
      );

      final engine = GameEngine();
      final result = engine.evaluateGame(
        game: game,
        completed: true,
        attempts: 1,
        accuracy: 0.95,
        streak: 2,
      );

      expect(result.completed, isTrue);
      expect(result.xpAwarded, greaterThanOrEqualTo(20));
      expect(result.starsAwarded, greaterThanOrEqualTo(1));
      expect(result.coinsAwarded, greaterThanOrEqualTo(5));
    });

    test('unlocks a badge when a learner earns enough stars', () {
      final game = GameModel(
        id: 'matra-match',
        title: 'Matra Match',
        description: 'Choose the correct matra.',
        levelId: 'level-2',
        category: 'matra',
        learningObjective: 'Choose the correct matra',
        skillTag: 'choice',
        difficulty: 'intermediate',
        baseXp: 25,
        baseStars: 1,
        estimatedMinutes: 5,
        tags: const ['matra', 'choice'],
      );

      final engine = GameEngine();
      final result = engine.evaluateGame(
        game: game,
        completed: true,
        attempts: 1,
        accuracy: 1.0,
        streak: 4,
      );

      expect(result.achievementsUnlocked, contains('star-collector'));
    });
  });
}
