import 'package:flutter/material.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_elevation.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    this.title,
    this.subtitle,
    this.child,
    this.leading,
    this.trailing,
    this.onTap,
    this.accentColor,
  });

  final String? title;
  final String? subtitle;
  final Widget? child;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final headerChildren = <Widget>[];
    if (leading != null) {
      headerChildren.add(leading!);
      headerChildren.add(const SizedBox(width: AppSpacing.md));
    }

    headerChildren.add(
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null)
              Text(title!, style: AppTypography.title.copyWith(color: AppColors.onSurface)),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(subtitle!, style: AppTypography.body.copyWith(color: AppColors.onSurfaceVariant)),
              ),
          ],
        ),
      ),
    );

    if (trailing != null) {
      headerChildren.add(trailing!);
    }

    final header = (title == null && subtitle == null)
        ? null
        : Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: headerChildren,
            ),
          );

    final body = child != null
        ? Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xs, AppSpacing.lg, AppSpacing.lg),
            child: child,
          )
        : null;

    return Card(
      elevation: AppElevation.sm,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      color: accentColor == null ? AppColors.surface : accentColor?.withValues(alpha: 0.12),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            header ?? const SizedBox.shrink(),
            body ?? const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

class AppLessonCard extends StatelessWidget {
  const AppLessonCard({super.key, required this.title, required this.subtitle, this.onTap});

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: title,
      subtitle: subtitle,
      accentColor: AppColors.lesson,
      onTap: onTap,
      leading: const Icon(Icons.menu_book, color: AppColors.lesson),
    );
  }
}

class AppRewardCard extends StatelessWidget {
  const AppRewardCard({super.key, required this.title, required this.subtitle, this.onTap});

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: title,
      subtitle: subtitle,
      accentColor: AppColors.reward,
      onTap: onTap,
      leading: const Icon(Icons.emoji_events, color: AppColors.reward),
    );
  }
}

class AppMissionCard extends StatelessWidget {
  const AppMissionCard({super.key, required this.title, required this.subtitle, this.onTap});

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: title,
      subtitle: subtitle,
      accentColor: AppColors.progress,
      onTap: onTap,
      leading: const Icon(Icons.flag, color: AppColors.progress),
    );
  }
}
