import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../models/sentence_model.dart';
import '../services/reading_service.dart';
import '../widgets/sentence_builder_widget.dart';

class SentenceBuilderScreen extends StatefulWidget {
  const SentenceBuilderScreen({super.key});

  @override
  State<SentenceBuilderScreen> createState() => _SentenceBuilderScreenState();
}

class _SentenceBuilderScreenState extends State<SentenceBuilderScreen> {
  final ReadingService _readingService = ReadingService();
  late final SentenceModel _sentence;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _sentence = _readingService.getSentencesForLevel('level-1').first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sentence builder'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Build the sentence', style: AppTypography.title),
              const SizedBox(height: AppSpacing.sm),
              Text(_sentence.translation, style: AppTypography.body),
              const SizedBox(height: AppSpacing.md),
              SentenceBuilderWidget(
                words: _sentence.wordOrder,
                answer: _sentence.text,
                onComplete: (done) {
                  setState(() {
                    _completed = done;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              if (_completed)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Great work!', style: AppTypography.title),
                        const SizedBox(height: AppSpacing.sm),
                        Text('You built a simple Nepali sentence. Next, try a longer one.'),
                      ],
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
