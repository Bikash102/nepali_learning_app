import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../services/reading_service.dart';

class ReadingComprehensionScreen extends StatelessWidget {
  const ReadingComprehensionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final story = ReadingService().getStories().first;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reading comprehension'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(story.title, style: AppTypography.title),
              const SizedBox(height: AppSpacing.sm),
              Text(story.summary, style: AppTypography.body),
              const SizedBox(height: AppSpacing.md),
              Text(story.content, style: const TextStyle(fontSize: 18)),
              const SizedBox(height: AppSpacing.lg),
              const Text('Questions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: AppSpacing.sm),
              ...story.questions.map((question) => Card(child: ListTile(title: Text(question)))),
            ],
          ),
        ),
      ),
    );
  }
}
