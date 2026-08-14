# Nepali Bhasha AI Technical Specification

## 1. Project Overview
Nepali Bhasha AI is a modular Flutter-based educational platform for teaching Nepali language and culture to children, families, teachers, and learners abroad. The product is designed to feel playful and encouraging rather than like traditional homework software.

## 2. Architecture
The application follows a layered Clean Architecture approach:
- Presentation layer: screens and widgets
- Application layer: use cases that coordinate domain behavior
- Domain layer: models and business rules
- Data layer: repositories and content providers
- Infrastructure layer: future persistence, sync, and AI services

This separation supports offline-first behavior, testability, and future cloud or AI integration.

## 3. Folder Structure
- lib/main.dart: application entry point
- lib/screens/: top-level screens such as home, learn, and progress
- lib/features/learn/domain/: domain models for lessons, progress, activities, and learning pillars
- lib/features/learn/application/: feature-level use cases
- lib/features/learn/data/: repositories and structured content providers
- lib/features/learn/presentation/: reusable widgets and detail views
- test/: widget, repository, and use-case tests

## 4. Core Models
- Lesson: represents structured learning content with metadata such as title, level, icon, and category.
- LearningPillar: represents broad product pillars such as Language, Culture, Creativity, and Intelligence.
- LearningProgress: tracks lesson completion state and streak information.
- LearningActivity: models the progression steps within a lesson such as Observe, Listen, and Practice.

## 5. Services
The current app uses simple in-process services that are designed to be replaced later by persistent or remote implementations.
- LessonUseCase: resolves featured lessons and lesson detail data.
- ProgressUseCase: updates and reads lesson progress.
- ActivityRepository: provides lesson-specific activity steps.

## 6. Repositories
- ContentRepositoryContract / ContentRepository: provides structured lesson and pillar content.
- ProgressRepositoryContract / InMemoryProgressRepository: stores progress data in memory for now.
- ActivityRepositoryContract / ActivityRepository: provides learning activities for each lesson.

## 7. Data Flow
1. The home screen renders content from repositories through presentation widgets.
2. Lesson cards navigate to a detail page.
3. The detail page uses LessonUseCase to retrieve lesson data.
4. Progress updates flow through ProgressUseCase into the progress repository.
5. Activity steps render from the activity repository as a structured learning path.

## 8. Navigation
The app currently uses named routes:
- /: home screen
- /learn: learn screen
- /progress: progress screen

Lesson cards open a detail page via a MaterialPageRoute.

## 9. Learning Engine
The learning engine is represented by structured content and progression logic:
- Lessons are content-driven rather than widget-driven.
- Lessons can expose learning stages such as Observe, Listen, Practice, and future Create/Review stages.
- The architecture is ready for more complex curriculum flows.

## 10. Content Engine
Educational content is stored in structured data objects rather than hardcoded directly in widgets. This allows localization, curriculum expansion, and future AI-driven personalization.

## 11. Story Engine
The current product foundation does not yet include a full story engine. The architecture is prepared for future story content modules that can reuse the same lesson and activity abstractions.

## 12. Games Engine
The current product foundation does not yet include game mechanics. The architecture can support future game modules that would integrate with rewards and progress.

## 13. Creative Engine
The current product foundation does not yet include full creative activities such as drawing or tracing. The learning pillars and activity model create a path for future creative features.

## 14. Audio System
The current app does not yet include audio playback. Audio support is an explicit future extension point for pronunciation practice and listening activities.

## 15. Rewards & Progress
Progress is tracked at the lesson level through LearningProgress and is designed to support future rewards, streaks, badges, and celebration experiences.

## 16. Parent Features
Parent-oriented features are not implemented yet. The architecture is prepared to support parent dashboards, child summaries, and teacher sharing in future milestones.

## 17. AI Extension Points
The app is structured to support future AI capabilities behind service interfaces, including:
- pronunciation coaching
- adaptive lesson recommendations
- child-friendly feedback
- content generation and personalization

## 18. Performance Considerations
- Keep UI simple and lightweight for younger learners.
- Favor small, composable widgets.
- Minimize unnecessary rebuilds.
- Keep content loading local and structured for fast startup.
- Plan for asset caching and offline persistence in later milestones.

## 19. Accessibility
Accessibility is part of the product design:
- large touch targets
- clear text hierarchy
- simple navigation
- positive feedback
- future support for screen readers and high contrast modes

## 20. Testing Strategy
The project uses Flutter tests for:
- widget rendering
- content repository behavior
- use-case behavior

Additional integration tests should be added as the app grows.

## 21. Known Limitations
- Progress storage is currently in memory and is not persistent across app restarts.
- The app does not yet include audio playback, story experiences, games, or full creative tools.
- The current content set is intentionally small and should be expanded.

## 22. Future Roadmap
- Implement persistent offline storage for progress and content.
- Add audio and pronunciation experiences.
- Introduce story and game modules.
- Add parent and teacher dashboards.
- Add AI-driven recommendations and coaching.
