import 'package:flutter/material.dart';

class ScoreDisplay extends StatelessWidget {
  const ScoreDisplay({super.key, required this.xp, required this.stars, required this.coins});

  final int xp;
  final int stars;
  final int coins;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _scoreChip(label: 'XP', value: xp.toString(), color: Colors.orange),
        const SizedBox(width: 8),
        _scoreChip(label: 'Stars', value: stars.toString(), color: Colors.amber),
        const SizedBox(width: 8),
        _scoreChip(label: 'Coins', value: coins.toString(), color: Colors.green),
      ],
    );
  }

  Widget _scoreChip({required String label, required String value, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 6),
          Text(value),
        ],
      ),
    );
  }
}
