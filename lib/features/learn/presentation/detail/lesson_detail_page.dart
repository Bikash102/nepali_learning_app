import 'package:flutter/material.dart';
import '../../application/lesson_use_case.dart';
import '../../application/progress_use_case.dart';
import '../../domain/learning_progress.dart';
import '../../domain/lesson.dart';
import '../learning_activity_steps.dart';
import '../lesson_flow/lesson_journey_page.dart';

class LessonDetailPage extends StatefulWidget {
  const LessonDetailPage({super.key, required this.lessonId});

  final String lessonId;

  @override
  State<LessonDetailPage> createState() => _LessonDetailPageState();
}

class _LessonDetailPageState extends State<LessonDetailPage> {
  late final LessonUseCase _lessonUseCase;
  late final ProgressUseCase _progressUseCase;
  late final Lesson _lesson;
  LearningProgress? _existingProgress;

  @override
  void initState() {
    super.initState();
    _lessonUseCase = LessonUseCase();
    _progressUseCase = ProgressUseCase();
    _lesson = _lessonUseCase.getLessonById(widget.lessonId);
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await _progressUseCase.getProgress(widget.lessonId);
    if (mounted) {
      setState(() {
        _existingProgress = progress;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_lesson.title),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _lesson.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(_lesson.description),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  Chip(label: Text('Level: ${_lesson.level}')),
                  Chip(label: Text('Module: ${_lesson.module}')),
                  Chip(
                    label: Text('Estimated: ${_lesson.estimatedMinutes} min'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_lesson.characters.isNotEmpty)
                Text('Characters: ${_lesson.characters.join(', ')}'),
              if (_lesson.words.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text('Words: ${_lesson.words.join(', ')}'),
              ],
              const SizedBox(height: 16),
              if (_existingProgress != null)
                Text(
                  _existingProgress!.completed
                      ? 'Completed • streak ${_existingProgress!.streak}'
                      : 'In progress • streak ${_existingProgress!.streak}',
                ),
              const SizedBox(height: 24),
              LearningActivitySteps(lessonId: widget.lessonId),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) =>
                            LessonJourneyPage(lessonId: widget.lessonId),
                      ),
                    );
                  },
                  child: const Text('Start lesson journey'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
