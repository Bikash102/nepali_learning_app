import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../application/progress_use_case.dart';
import '../data/content_repository.dart';
import '../domain/lesson.dart';
import 'lesson_flow/flashcard_widget.dart';
import 'lesson_flow/lesson_audio_player_widget.dart';

class StoryCultureScreen extends StatefulWidget {
  const StoryCultureScreen({super.key});

  @override
  State<StoryCultureScreen> createState() => _StoryCultureScreenState();
}

class _StoryCultureScreenState extends State<StoryCultureScreen> {
  final ContentRepository _repository = ContentRepository();
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  late final List<Lesson> _allLessons;
  List<Lesson> _filteredLessons = [];
  Lesson? _selectedLesson;
  String _selectedCategory = 'all';
  final Set<String> _masteredLessonIds = <String>{};

  @override
  void initState() {
    super.initState();
    _allLessons = _repository.getStoryAndCultureLessons();
    _filteredLessons = _allLessons;
    _selectedLesson = _allLessons.firstOrNull;
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progressItems = await _progressUseCase.getAllProgress();
    if (!mounted) return;
    setState(() {
      _masteredLessonIds.addAll(
        progressItems.where((item) => item.completed).map((item) => item.lessonId),
      );
    });
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _filteredLessons = category == 'all'
          ? _allLessons
          : _allLessons.where((lesson) => lesson.category == category).toList();
      if (_filteredLessons.isNotEmpty) {
        _selectedLesson = _filteredLessons.first;
      }
    });
  }

  Future<void> _markMastered(Lesson lesson) async {
    await _progressUseCase.markLessonCompleted(lesson.id);
    if (!mounted) return;
    setState(() {
      _masteredLessonIds.add(lesson.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final masteredCount = _masteredLessonIds.length;
    final storyCount = _allLessons.where((lesson) => lesson.category == 'stories').length;
    final cultureCount = _allLessons.where((lesson) => lesson.category == 'culture').length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stories & Culture'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.dialog),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Stories make Nepali language feel natural', style: AppTypography.title),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Children explore stories, values, food, places, and festivals through a familiar learning path.', style: AppTypography.body),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        _statChip('Stories', '$storyCount'),
                        _statChip('Culture', '$cultureCount'),
                        _statChip('Mastered', '$masteredCount'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  _filterChip('all', 'All'),
                  _filterChip('stories', 'Stories'),
                  _filterChip('culture', 'Culture'),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (_selectedLesson != null) ...[
                Text('Featured experience', style: AppTypography.title),
                const SizedBox(height: AppSpacing.md),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_selectedLesson!.title, style: AppTypography.title),
                        const SizedBox(height: AppSpacing.sm),
                        Text(_selectedLesson!.description, style: AppTypography.body),
                        const SizedBox(height: AppSpacing.md),
                        FlashCardWidget(
                          character: _selectedLesson!.exampleWord.isNotEmpty ? _selectedLesson!.exampleWord : _selectedLesson!.title,
                          romanization: _selectedLesson!.romanization,
                          meaning: _selectedLesson!.englishMeaning.isNotEmpty ? _selectedLesson!.englishMeaning : _selectedLesson!.description,
                          exampleWord: _selectedLesson!.exampleWord,
                          onAudioPlay: () {},
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LessonAudioPlayerWidget(label: 'Hear ${_selectedLesson!.title}', onPlay: () {}),
                        const SizedBox(height: AppSpacing.md),
                        if (_selectedLesson!.exampleSentence.isNotEmpty)
                          Text('Story line: ${_selectedLesson!.exampleSentence}', style: AppTypography.body),
                        const SizedBox(height: AppSpacing.md),
                        ElevatedButton.icon(
                          onPressed: () => _markMastered(_selectedLesson!),
                          icon: const Icon(Icons.auto_awesome),
                          label: const Text('Mark completed'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              Text('Explore content', style: AppTypography.title),
              const SizedBox(height: AppSpacing.md),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filteredLessons.length,
                separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final lesson = _filteredLessons[index];
                  final mastered = _masteredLessonIds.contains(lesson.id);
                  return ListTile(
                    onTap: () => setState(() {
                      _selectedLesson = lesson;
                    }),
                    tileColor: mastered ? AppColors.primary.withValues(alpha: 0.08) : null,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                    leading: CircleAvatar(
                      backgroundColor: AppColors.secondary.withValues(alpha: 0.15),
                      child: Text(lesson.title, style: const TextStyle(fontSize: 20)),
                    ),
                    title: Text(lesson.title),
                    subtitle: Text(lesson.englishMeaning.isNotEmpty ? lesson.englishMeaning : lesson.description),
                    trailing: Icon(mastered ? Icons.check_circle : Icons.arrow_forward_ios, color: AppColors.primary),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterChip(String value, String label) {
    final selected = _selectedCategory == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => _selectCategory(value),
    );
  }

  Widget _statChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

extension _FirstOrNull<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
