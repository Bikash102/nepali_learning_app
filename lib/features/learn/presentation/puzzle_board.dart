import 'package:flutter/material.dart';

class PuzzleBoard extends StatelessWidget {
  const PuzzleBoard({super.key, required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items
          .map(
            (item) => Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.blue.shade100,
              ),
              child: Text(item, style: const TextStyle(fontSize: 24)),
            ),
          )
          .toList(),
    );
  }
}
