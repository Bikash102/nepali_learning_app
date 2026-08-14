import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';

class DesignSystemPreviewScreen extends StatelessWidget {
  const DesignSystemPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Design System Preview')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Typography', style: AppTypography.heading.copyWith(color: AppColors.onSurface)),
              const SizedBox(height: AppSpacing.md),
              Text('Display', style: AppTypography.display.copyWith(color: AppColors.onSurface)),
              Text('Heading', style: AppTypography.heading.copyWith(color: AppColors.onSurface)),
              Text('Title', style: AppTypography.title.copyWith(color: AppColors.onSurface)),
              Text('Subtitle', style: AppTypography.subtitle.copyWith(color: AppColors.onSurfaceVariant)),
              Text('Body', style: AppTypography.body.copyWith(color: AppColors.onSurface)),
              Text('Caption', style: AppTypography.caption.copyWith(color: AppColors.onSurfaceVariant)),
              const SizedBox(height: AppSpacing.xl),
              Text('Buttons', style: AppTypography.heading.copyWith(color: AppColors.onSurface)),
              const SizedBox(height: AppSpacing.md),
              AppPrimaryButton(label: 'Start learning', onPressed: () {}, semanticLabel: 'Start learning journey'),
              const SizedBox(height: AppSpacing.md),
              AppSecondaryButton(label: 'Try speaking', onPressed: () {}, semanticLabel: 'Try speaking practice'),
              const SizedBox(height: AppSpacing.md),
              AppOutlineButton(label: 'See progress', onPressed: () {}, semanticLabel: 'See progress'),
              const SizedBox(height: AppSpacing.xl),
              Text('Cards', style: AppTypography.heading.copyWith(color: AppColors.onSurface)),
              const SizedBox(height: AppSpacing.md),
              const AppLessonCard(title: 'Lesson: Welcome', subtitle: 'A bright and friendly first lesson'),
              const SizedBox(height: AppSpacing.md),
              const AppRewardCard(title: 'Reward unlocked', subtitle: 'You earned a shiny badge'),
              const SizedBox(height: AppSpacing.md),
              const AppMissionCard(title: 'Today’s mission', subtitle: 'Practice three times and celebrate'),
            ],
          ),
        ),
      ),
    );
  }
}
