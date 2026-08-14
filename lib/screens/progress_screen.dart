import 'package:flutter/material.dart';
import '../features/learn/application/progress_use_case.dart';
import '../features/learn/data/content_repository.dart';
import '../features/learn/domain/learning_progress.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  late final ProgressUseCase _progressUseCase;
  List<LearningProgress> _progressItems = const [];

  @override
  void initState() {
    super.initState();
    _progressUseCase = ProgressUseCase();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await _progressUseCase.getAllProgress();
    if (mounted) {
      setState(() {
        _progressItems = progress;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _progressItems
        .where((item) => item.completed)
        .length;
    final totalCount = ContentRepository().getAllLessons().length;
    final streakCount = _progressItems.fold<int>(
      0,
      (sum, item) => sum + item.streak,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your learning summary',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: completedCount == 0 ? 0 : completedCount / totalCount,
            ),
            const SizedBox(height: 12),
            Text('$completedCount of $totalCount lessons completed'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              children: [
                Chip(label: Text('$completedCount completed')),
                Chip(label: Text('$streakCount streak points')),
                Chip(label: const Text('Daily streak ready')),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Completed lessons',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: _progressItems
                    .where((item) => item.completed)
                    .map(
                      (item) => Card(
                        child: ListTile(
                          title: Text(item.lessonId),
                          subtitle: Text('Streak: ${item.streak}'),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
