# Feature Implementation Prompt

Use this prompt for repeatable implementation work in the project.

## Prompt
Analyze the current Flutter codebase. Identify the highest-priority incomplete MVP feature. Implement it using the existing architecture. Reuse existing widgets and services. Run `flutter analyze` and `flutter test`. Fix all issues. Summarize the changes, list modified files, and recommend the next implementation task.

## How to use it
- Start from the current codebase rather than redesigning the product.
- Prefer extending existing domain models, services, repositories, and UI components.
- Keep changes aligned with the current feature-based Flutter architecture.
- Validate with static analysis and tests before finishing.

## Expected outcome
A small, well-scoped implementation that improves the product without introducing unnecessary complexity.
