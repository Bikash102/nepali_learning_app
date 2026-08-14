import 'package:flutter/material.dart';
import '../application/curriculum_engine_service.dart';

class CurriculumDashboard extends StatelessWidget {
  const CurriculumDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final service = const CurriculumEngineService();
    final stages = service.buildStages();
    final lessons = service.buildLessonsForAgeGroup('5-6');

    return Scaffold(
      appBar: AppBar(title: const Text('Curriculum Engine')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Curriculum stages', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...stages.map((stage) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(stage.title),
                    subtitle: Text('${stage.description}\nThemes: ${stage.themes.length}'),
                  ),
                )),
            const SizedBox(height: 20),
            Text('Sample lessons for age group 5-6', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...lessons.map((lesson) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(lesson.title),
                    subtitle: Text('${lesson.learningObjective}\nDifficulty: ${lesson.difficulty}'),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
