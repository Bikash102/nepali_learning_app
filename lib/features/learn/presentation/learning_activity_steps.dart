import 'package:flutter/material.dart';
import '../data/activity_repository.dart';
import '../domain/learning_activity.dart';

class LearningActivitySteps extends StatelessWidget {
  const LearningActivitySteps({
    super.key,
    required this.lessonId,
    this._repository,
  });

  final String lessonId;
  final ActivityRepositoryContract? _repository;

  @override
  Widget build(BuildContext context) {
    final repository = _repository ?? ActivityRepository();
    final activities = repository.getActivitiesForLesson(lessonId);

    if (activities.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Your learning path',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...activities.map((activity) => _ActivityCard(activity: activity)),
      ],
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.activity});

  final LearningActivity activity;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepPurple.shade100,
          child: Text(activity.icon, style: const TextStyle(fontSize: 18)),
        ),
        title: Text(activity.title),
        subtitle: Text('${activity.stage} • ${activity.description}'),
      ),
    );
  }
}
