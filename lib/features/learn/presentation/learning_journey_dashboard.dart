import 'package:flutter/material.dart';
import '../application/learning_journey_service.dart';
import '../domain/learning_world.dart';

class LearningJourneyDashboard extends StatelessWidget {
  const LearningJourneyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final service = const LearningJourneyService();
    final worlds = service.buildWorlds(
      lessons: const [],
      completedLessonIds: const {},
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Journey')),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: worlds.length,
          itemBuilder: (context, index) {
            final world = worlds[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(child: Text(world.icon)),
                title: Text('${world.title} • ${world.subtitle}'),
                subtitle: Text(world.objectives.join(' • ')),
                trailing: _statusBadge(world.status),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _statusBadge(LearningWorldStatus status) {
    switch (status) {
      case LearningWorldStatus.completed:
        return const Chip(label: Text('Completed'));
      case LearningWorldStatus.current:
        return const Chip(label: Text('Current'));
      case LearningWorldStatus.unlocked:
        return const Chip(label: Text('Unlocked'));
      case LearningWorldStatus.locked:
        return const Chip(label: Text('Locked'));
    }
  }
}
