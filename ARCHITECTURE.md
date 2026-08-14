# Architecture Notes

## Purpose
This app is structured as a modular Flutter platform for educational content that can grow into a multilingual, AI-ready product.

## Folder structure
- lib/features/learn/domain: domain models such as Lesson.
- lib/features/learn/data: repositories and content providers.
- lib/features/learn/presentation: reusable UI widgets for learning content.
- lib/screens: top-level app screens.

## Core principles
- Separate UI from content logic.
- Keep business logic behind repository abstractions.
- Make content data-driven so future localization and AI features can be added without rewriting widgets.
- Preserve child-friendly, accessible interactions.

## Extension points
- Add new subjects by introducing new feature folders.
- Replace the content repository implementation without changing the UI layer.
- Add AI services behind interfaces in the data layer.

## Maintenance notes
- Prefer small, focused helpers over large inline logic blocks when the same behavior is reused.
- Keep refactors behavior-preserving and verify them with `flutter analyze` and `flutter test`.
- Favor `const` constructors and simple widget composition for better rebuild efficiency.
