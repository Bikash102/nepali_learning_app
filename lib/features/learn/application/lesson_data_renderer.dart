import 'package:flutter/material.dart';

import '../domain/lesson_activity.dart';
import '../domain/lesson.dart';

class LessonDataRenderer extends StatelessWidget {
  const LessonDataRenderer({super.key, required this.lesson, required this.activities});

  final Lesson lesson;
  final List<LessonActivity> activities;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(lesson.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(lesson.description, style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 16),
        ...activities.map((activity) => _buildActivityCard(activity)),
      ],
    );
  }

  Widget _buildActivityCard(LessonActivity activity) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(_iconFor(activity.type)),
        title: Text(activity.title ?? activity.type.name),
        subtitle: Text(activity.prompt ?? activity.description ?? 'Activity from data'),
      ),
    );
  }

  IconData _iconFor(LessonActivityType type) {
    return switch (type) {
      LessonActivityType.learn => Icons.school,
      LessonActivityType.listen => Icons.volume_up,
      LessonActivityType.repeat => Icons.record_voice_over,
      LessonActivityType.match => Icons.shuffle,
      LessonActivityType.trace => Icons.draw,
      LessonActivityType.multipleChoice => Icons.quiz,
      LessonActivityType.dragAndDrop => Icons.touch_app,
      LessonActivityType.speakingPractice => Icons.mic,
      LessonActivityType.review => Icons.refresh,
      LessonActivityType.miniQuiz => Icons.fact_check,
    };
  }
}
