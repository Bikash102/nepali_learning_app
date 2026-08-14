import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../application/progress_use_case.dart';
import '../data/content_repository.dart';
import '../domain/lesson.dart';
import 'lesson_flow/flashcard_widget.dart';
import 'lesson_flow/lesson_audio_player_widget.dart';

class GamifiedLearningScreen extends StatefulWidget {
  const GamifiedLearningScreen({super.key});

  @override
  State<GamifiedLearningScreen> createState() => _GamifiedLearningScreenState();
}

class _GamifiedLearningScreenState extends State<GamifiedLearningScreen> {
  final ContentRepository _repository = ContentRepository();
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  late final List<Lesson> _allLessons;
  List<Lesson> _filteredLessons = [];
  Lesson? _selectedLesson;
  final Set<String> _masteredLessonIds = <String>{};
  String _selectedCategory = 'all';

  @override
  void initState() {
    super.initState();
    _allLessons = _repository.getGamifiedLessons();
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
    final xpEarned = _masteredLessonIds.length * 25;
    final stars = _masteredLessonIds.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gamified Learning'),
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
                  color: AppColors.reward.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.dialog),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Play, learn, and earn rewards', style: AppTypography.title),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Every game supports letters, words, stories, and cultural learning.', style: AppTypography.body),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        _statChip('XP', '$xpEarned'),
                        _statChip('Stars', '$stars'),
                        _statChip('Badges', '${_masteredLessonIds.length}'),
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
                  _filterChip('games', 'Games'),
                  _filterChip('rewards', 'Rewards'),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (_selectedLesson != null) ...[
                Text('Featured game', style: AppTypography.title),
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
                        Text('Reward: ${_selectedLesson!.reward}', style: AppTypography.body),
                        const SizedBox(height: AppSpacing.md),
                        ElevatedButton.icon(
                          onPressed: () => _markMastered(_selectedLesson!),
                          icon: const Icon(Icons.emoji_events),
                          label: const Text('Claim reward'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              Text('Game path', style: AppTypography.title),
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
                      backgroundColor: AppColors.reward.withValues(alpha: 0.15),
                      child: Text(lesson.title, style: const TextStyle(fontSize: 16)),
                    ),
                    title: Text(lesson.title),
                    subtitle: Text(lesson.englishMeaning.isNotEmpty ? lesson.englishMeaning : lesson.description),
                    trailing: Icon(mastered ? Icons.check_circle : Icons.sports_esports, color: AppColors.primary),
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
