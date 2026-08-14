import 'package:flutter/material.dart';
import '../data/content_repository.dart';
import '../domain/lesson_content_model.dart';
import 'learning_card.dart';
import 'lesson_flow/lesson_play_screen.dart';

class FeaturedLessons extends StatelessWidget {
  const FeaturedLessons({super.key, this._repository});
  final ContentRepositoryContract? _repository;

  @override
  Widget build(BuildContext context) {
    final repository = _repository ?? ContentRepository();
    final lessons = repository.getFeaturedLessons();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Featured lessons',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...lessons.map((lesson) {
          final content = LessonContentModel.fromLesson(lesson);
          return LearningCard(
            content: content,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => LessonPlayScreen(lessonId: lesson.id),
                ),
              );
            },
          );
        }),
      ],
    );
  }
}

