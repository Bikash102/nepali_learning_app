import 'package:flutter/material.dart';
import '../features/learn/application/learning_path_service.dart';
import '../features/learn/application/progress_use_case.dart';
import '../features/learn/data/content_repository.dart';
import '../features/learn/domain/lesson.dart';
import '../features/learn/presentation/lesson_flow/lesson_play_screen.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  late final ContentRepository _repository;
  late final ProgressUseCase _progressUseCase;
  late final LearningPathService _learningPathService;
  List<Lesson> _lessons = const [];
  Set<String> _completedLessonIds = const {};

  @override
  void initState() {
    super.initState();
    _repository = ContentRepository();
    _progressUseCase = ProgressUseCase();
    _learningPathService = const LearningPathService();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progressItems = await _progressUseCase.getAllProgress();
    if (!mounted) return;

    setState(() {
      _completedLessonIds = progressItems
          .where((item) => item.completed)
          .map((item) => item.lessonId)
          .toSet();
      _lessons = _repository.getAllLessons();
    });
  }

  @override
  Widget build(BuildContext context) {
    final groupedLessons = <String, List<Lesson>>{};
    for (final lesson in _lessons) {
      groupedLessons.putIfAbsent(lesson.module, () => []).add(lesson);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Level 1: Nepali Basics',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'A complete beginner journey with letters, numbers, and vocabulary.',
            ),
            const SizedBox(height: 20),
            ...groupedLessons.entries.map(
              (entry) => _ModuleSection(
                title: entry.key,
                lessons: entry.value,
                completedLessonIds: _completedLessonIds,
                learningPathService: _learningPathService,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleSection extends StatelessWidget {
  const _ModuleSection({
    required this.title,
    required this.lessons,
    required this.completedLessonIds,
    required this.learningPathService,
  });

  final String title;
  final List<Lesson> lessons;
  final Set<String> completedLessonIds;
  final LearningPathService learningPathService;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...lessons.map(
                (lesson) => _LessonRow(
                  lesson: lesson,
                  completed: completedLessonIds.contains(lesson.id),
                  isUnlocked: learningPathService.isLessonUnlocked(
                    lesson,
                    completedLessonIds,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

class _LessonRow extends StatelessWidget {
  const _LessonRow({
    required this.lesson,
    required this.completed,
    required this.isUnlocked,
  });

  final Lesson lesson;
  final bool completed;
  final bool isUnlocked;

  @override
  Widget build(BuildContext context) {
    final statusLabel = completed
        ? 'Completed'
        : isUnlocked
        ? 'Unlocked'
        : 'Locked';

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(
          backgroundColor: completed
              ? Colors.green.shade100
              : isUnlocked
              ? Colors.deepPurple.shade100
              : Colors.grey.shade200,
          child: Text(lesson.icon, style: const TextStyle(fontSize: 18)),
        ),
        title: Text(lesson.title),
        subtitle: Text(
          '${lesson.description} • ${lesson.estimatedMinutes} min',
        ),
        trailing: Chip(label: Text(statusLabel)),
        onTap: isUnlocked
            ? () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        LessonPlayScreen(lessonId: lesson.id),
                  ),
                );
              }
            : null,
      ),
    );
  }
}
