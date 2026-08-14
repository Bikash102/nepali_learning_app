import 'package:flutter/material.dart';
import '../application/game_engine.dart';
import '../domain/game_model.dart';

class GameCard extends StatelessWidget {
  const GameCard({super.key, required this.game, this.onPressed});

  final GameModel game;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final engine = GameEngine();
    final sampleResult = engine.evaluateGame(
      game: game,
      completed: true,
      attempts: 1,
      accuracy: 0.95,
      streak: 3,
    );

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(child: Text(game.icon)),
        title: Text(game.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(game.description),
            const SizedBox(height: 4),
            Text('XP ${sampleResult.xpAwarded} • Stars ${sampleResult.starsAwarded}'),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.play_arrow),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
