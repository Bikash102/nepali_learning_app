import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../../../features/learn/application/progress_use_case.dart';
import '../models/letter_learning_lesson.dart';
import '../services/lesson_content_engine.dart';
import '../widgets/letter_learning_card.dart';
import '../widgets/matra_selector.dart';

class LetterLearningScreen extends StatefulWidget {
  const LetterLearningScreen({super.key, this.lessonId = 'ka'});

  final String lessonId;

  @override
  State<LetterLearningScreen> createState() => _LetterLearningScreenState();
}

class _LetterLearningScreenState extends State<LetterLearningScreen> {
  late final LessonContentEngine _engine;
  late final ProgressUseCase _progressUseCase;
  late LetterLearningLesson _lesson;
  String? _selectedSound;
  bool _completed = false;
  String _feedback = 'Tap the card to hear the sound.';

  @override
  void initState() {
    super.initState();
    _engine = LessonContentEngine();
    _progressUseCase = ProgressUseCase();
    _lesson = _engine.getLesson(widget.lessonId);
  }

  void _playAudio() {
    setState(() {
      _feedback = 'Listening to ${_lesson.romanization}';
    });
  }

  void _checkSound(String option) {
    setState(() {
      _selectedSound = option;
      if (option == _lesson.romanization) {
        _feedback = 'Correct! That is the sound for ${_lesson.letter}.';
        _completed = true;
      } else {
        _feedback = 'Try again. Listen carefully.';
      }
    });
  }

  Future<void> _completeLesson() async {
    await _progressUseCase.markLessonCompleted(_lesson.id);
    if (!mounted) return;
    setState(() {
      _feedback = 'Great writing! You completed the lesson.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Learn ${_lesson.letter}'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LetterLearningCard(
                letter: _lesson.letter,
                romanization: _lesson.romanization,
                meaning: _lesson.englishMeaning,
                exampleWord: _lesson.exampleWord,
                onPlay: _playAudio,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Matra forms', style: AppTypography.title),
              const SizedBox(height: AppSpacing.sm),
              MatraSelector(
                forms: _lesson.matraForms.map((form) => form.form).toList(),
                onSelect: (form) {
                  setState(() {
                    _feedback = 'You selected $form';
                  });
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Choose the correct sound', style: AppTypography.title),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: _lesson.quizOptions.map((option) {
                  final selected = _selectedSound == option;
                  return ChoiceChip(
                    label: Text(option),
                    selected: selected,
                    onSelected: (_) => _checkSound(option),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.lg),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_lesson.exampleWord, style: AppTypography.title),
                      const SizedBox(height: AppSpacing.sm),
                      Text(_lesson.exampleSentence, style: AppTypography.body),
                      const SizedBox(height: AppSpacing.sm),
                      Text(_lesson.exampleWordMeaning, style: AppTypography.caption),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(_feedback, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: AppSpacing.md),
              ElevatedButton.icon(
                onPressed: _completed ? _completeLesson : null,
                icon: const Icon(Icons.celebration_outlined),
                label: const Text('Complete lesson'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
