# Change Log

## 2026-07-30
- Feature: Added structured lesson content, progress tracking, and learning progression activities.
- Files affected: lib/features/learn/domain/lesson.dart, lib/features/learn/domain/learning_pillar.dart, lib/features/learn/domain/learning_progress.dart, lib/features/learn/domain/learning_activity.dart, lib/features/learn/data/content_repository.dart, lib/features/learn/data/progress_repository.dart, lib/features/learn/data/activity_repository.dart, lib/features/learn/application/lesson_use_case.dart, lib/features/learn/application/progress_use_case.dart, lib/features/learn/presentation/featured_lessons.dart, lib/features/learn/presentation/learning_pillars.dart, lib/features/learn/presentation/learning_activity_steps.dart, lib/features/learn/presentation/detail/lesson_detail_page.dart, test/*.
- Reason for change: Introduced a modular, content-driven foundation for the learning experience and created a path toward offline-first progress support.
- Architectural impact: Strengthened Clean Architecture boundaries between domain, data, application, and presentation layers.
