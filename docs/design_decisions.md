# Design Decisions

## Decision: Use structured content repositories instead of widget-embedded lesson content
- Problem: Educational content was at risk of being hardcoded into screens, making later localization and curriculum growth difficult.
- Options considered:
  - Keep all lesson content directly inside widgets.
  - Use local structured models and repository abstraction.
- Decision made: Use domain models plus repository abstractions for lessons, pillars, activities, and progress.
- Reasoning: This keeps the UI simple, supports future localization, and makes testing and future AI integration easier.
- Trade-offs: Slightly more setup upfront, but significantly better maintainability and extensibility.

## Decision: Separate progress tracking behind an application use case
- Problem: Progress behavior could easily become tightly tied to UI logic.
- Options considered:
  - Handle progress directly inside the screen widget.
  - Route progress updates through a dedicated use case.
- Decision made: Use a ProgressUseCase with a repository interface.
- Reasoning: This keeps business rules testable and allows future persistence or cloud sync without UI changes.
- Trade-offs: Adds one more layer, but improves correctness and future flexibility.
