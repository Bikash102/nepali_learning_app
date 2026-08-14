import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../application/progress_use_case.dart';
import '../data/content_repository.dart';
import '../domain/lesson.dart';
import 'lesson_flow/flashcard_widget.dart';
import 'lesson_flow/lesson_audio_player_widget.dart';

class WordBuilderScreen extends StatefulWidget {
  const WordBuilderScreen({super.key});

  @override
  State<WordBuilderScreen> createState() => _WordBuilderScreenState();
}

class _WordBuilderScreenState extends State<WordBuilderScreen> {
  final ContentRepository _repository = ContentRepository();
  final ProgressUseCase _progressUseCase = ProgressUseCase();

  late final List<Lesson> _allLessons;
  List<Lesson> _filteredLessons = [];
  Lesson? _selectedLesson;
  String _selectedCategory = 'all';
  final Set<String> _favorites = <String>{};
  final Set<String> _masteredLessonIds = <String>{};
  final TextEditingController _guessController = TextEditingController();
  String? _feedback;

  @override
  void initState() {
    super.initState();
    _allLessons = _repository.getWordBuilderLessons();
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

  @override
  void dispose() {
    _guessController.dispose();
    super.dispose();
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
      _guessController.clear();
      _feedback = null;
    });
  }

  Future<void> _markMastered(Lesson lesson) async {
    await _progressUseCase.markLessonCompleted(lesson.id);
    if (!mounted) return;
    setState(() {
      _masteredLessonIds.add(lesson.id);
    });
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_favorites.contains(id)) {
        _favorites.remove(id);
      } else {
        _favorites.add(id);
      }
    });
  }

  void _checkGuess() {
    final lesson = _selectedLesson;
    if (lesson == null) return;
    final expected = lesson.exampleWord.isNotEmpty ? lesson.exampleWord : lesson.title;
    final answer = _guessController.text.trim();
    setState(() {
      _feedback = answer.toLowerCase() == expected.toLowerCase()
          ? 'Great work! You built the word.'
          : 'Try again with the Nepali word.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final masteredCount = _masteredLessonIds.length;
    final reviewNeeded = _allLessons.length - masteredCount;
    final xpEarned = masteredCount * 25;
    final vocabularyLevel = masteredCount >= 12 ? 'Growing' : masteredCount >= 6 ? 'Building' : 'Beginning';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Word Builder'),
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
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.dialog),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Build words from letters and sounds', style: AppTypography.title),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Children move from matras to words, sentences, and cultural vocabulary.', style: AppTypography.body),
                    const SizedBox(height: AppSpacing.md),
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: [
                        _statChip('Words learned', '$masteredCount'),
                        _statChip('Words mastered', '$masteredCount'),
                        _statChip('Level', vocabularyLevel),
                        _statChip('Review needed', '$reviewNeeded'),
                        _statChip('XP earned', '$xpEarned'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  _filterChip('all', 'All'),
                  _filterChip('matras', 'Matras'),
                  _filterChip('words', 'Words'),
                  _filterChip('sentences', 'Sentences'),
                  _filterChip('culture', 'Culture'),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (_selectedLesson != null) ...[
                Text('Featured lesson', style: AppTypography.title),
                const SizedBox(height: AppSpacing.md),
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(_selectedLesson!.title, style: AppTypography.title),
                            ),
                            IconButton(
                              onPressed: () => _toggleFavorite(_selectedLesson!.id),
                              icon: Icon(
                                _favorites.contains(_selectedLesson!.id) ? Icons.favorite : Icons.favorite_border,
                                color: _favorites.contains(_selectedLesson!.id) ? AppColors.secondary : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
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
                        LessonAudioPlayerWidget(
                          label: 'Hear ${_selectedLesson!.title}',
                          onPlay: () {},
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: [
                            if (_selectedLesson!.exampleSentence.isNotEmpty)
                              _pill('Sentence: ${_selectedLesson!.exampleSentence}'),
                            if (_selectedLesson!.syllableBreakdown.isNotEmpty)
                              _pill('Syllables: ${_selectedLesson!.syllableBreakdown.join(' • ')}'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () => _markMastered(_selectedLesson!),
                                icon: const Icon(Icons.emoji_events_outlined),
                                label: const Text('Mark mastered'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              Text('Word games', style: AppTypography.title),
              const SizedBox(height: AppSpacing.md),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Build the word', style: AppTypography.title.copyWith(fontSize: 18)),
                      const SizedBox(height: AppSpacing.sm),
                      Text('Type the Nepali word you see in the lesson card.', style: AppTypography.body),
                      const SizedBox(height: AppSpacing.md),
                      TextField(
                        controller: _guessController,
                        decoration: const InputDecoration(labelText: 'Write the word'),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      if (_feedback != null)
                        Text(_feedback!, style: const TextStyle(color: AppColors.primary)),
                      const SizedBox(height: AppSpacing.sm),
                      ElevatedButton(onPressed: _checkGuess, child: const Text('Check answer')),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Learning path', style: AppTypography.title),
              const SizedBox(height: AppSpacing.md),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _filteredLessons.length,
                separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final lesson = _filteredLessons[index];
                  final isMastered = _masteredLessonIds.contains(lesson.id);
                  return ListTile(
                    onTap: () => setState(() {
                      _selectedLesson = lesson;
                      _guessController.clear();
                      _feedback = null;
                    }),
                    tileColor: isMastered ? AppColors.primary.withValues(alpha: 0.08) : null,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
                    leading: CircleAvatar(
                      backgroundColor: AppColors.lesson.withValues(alpha: 0.15),
                      child: Text(lesson.title, style: const TextStyle(fontSize: 24)),
                    ),
                    title: Text(lesson.title),
                    subtitle: Text(lesson.englishMeaning.isNotEmpty ? lesson.englishMeaning : lesson.description),
                    trailing: Icon(isMastered ? Icons.check_circle : Icons.arrow_forward_ios, color: AppColors.primary),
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

  Widget _pill(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }
}

extension _FirstOrNull<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
