import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../services/grammar_service.dart';
import '../services/reading_progress_service.dart';
import '../services/reading_service.dart';

class ReadingProgressionScreen extends StatelessWidget {
  const ReadingProgressionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final readingService = ReadingService();
    final grammarService = GrammarService();
    final progressService = ReadingProgressService();
    final summary = progressService.getSummary();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reading progression'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Reading journey', style: AppTypography.title),
              const SizedBox(height: AppSpacing.sm),
              Text('Children move from single words to stories and conversation.', style: AppTypography.body),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  _chip('Reading level', '${summary['readingLevel']}'),
                  _chip('Grammar', '${summary['grammarMastery']}'),
                  _chip('Vocabulary', '${summary['vocabularySize']}'),
                  _chip('Listening', '${summary['listeningSkill']}'),
                  _chip('Speaking', '${summary['speakingConfidence']}'),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Sample sentences', style: AppTypography.title),
              const SizedBox(height: AppSpacing.sm),
              ...readingService.getSentencesForLevel('level-1').map((sentence) => Card(child: ListTile(title: Text(sentence.text), subtitle: Text(sentence.translation)))),
              const SizedBox(height: AppSpacing.lg),
              Text('Grammar themes', style: AppTypography.title),
              const SizedBox(height: AppSpacing.sm),
              ...grammarService.getGrammarForLevel('beginner').map((grammar) => Card(child: ListTile(title: Text(grammar.name), subtitle: Text(grammar.description)))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text('$label: $value'),
    );
  }
}
