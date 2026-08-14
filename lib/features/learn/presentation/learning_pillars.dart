import 'package:flutter/material.dart';
import '../data/content_repository.dart';
import '../domain/learning_pillar.dart';

class LearningPillars extends StatelessWidget {
  const LearningPillars({super.key, this._repository});

  final ContentRepositoryContract? _repository;

  @override
  Widget build(BuildContext context) {
    final repository = _repository ?? ContentRepository();
    final pillars = repository.getLearningPillars();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Discover the journey',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: pillars
              .map((pillar) => _PillarChip(pillar: pillar))
              .toList(),
        ),
      ],
    );
  }
}

class _PillarChip extends StatelessWidget {
  const _PillarChip({required this.pillar});

  final LearningPillar pillar;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Text(pillar.icon, style: const TextStyle(fontSize: 18)),
      label: Text(pillar.title),
      backgroundColor: Colors.deepPurple.shade50,
      side: BorderSide(color: Colors.deepPurple.shade100),
    );
  }
}
