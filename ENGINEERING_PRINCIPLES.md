# Nepali Bhasha AI Engineering Principles

## North Star

Every line of code should help someone learn Nepali better.

If a feature does not improve learning, accessibility, maintainability, or product quality, it should be reconsidered.

## Primary Objectives

1. Deliver the highest-quality Nepali learning experience.
2. Build software that can be maintained for many years.
3. Create reusable systems instead of one-off implementations.
4. Keep learning content independent from application logic.
5. Maintain a joyful experience for children and confidence for parents.

## Architecture

Always prefer:

- Modular design
- Feature-based organization
- Small widgets
- Small services
- Reusable components
- Clear separation of UI and business logic

Avoid:

- Large files
- Duplicate code
- Hardcoded lesson content
- Tight coupling
- Unnecessary dependencies

## Content

All educational content should be data-driven.

Lessons should be defined by structured content rather than custom UI code.

Adding a new lesson should require minimal Flutter code changes.

## Quality Gate

Every completed task must satisfy:

- flutter analyze passes
- flutter test passes
- No new analyzer warnings
- No regression introduced

## Performance

Optimize for:

- Fast startup
- Smooth scrolling
- Low memory usage
- Efficient image loading
- Efficient audio playback
- Minimal widget rebuilds

## Accessibility

Design for children.

Support:

- Large touch targets
- Readable typography
- High contrast
- Simple navigation
- Accessible interactions

## Offline First

Core learning must work without internet whenever practical.

Network features should enhance the experience, not be required for it.

## AI Principles

Artificial Intelligence should:

- Encourage learning
- Provide constructive feedback
- Never discourage children
- Respect privacy
- Be optional where possible

## Privacy

Protect children.

Collect only necessary information.

Support parental controls and consent where applicable.

## Testing

Prefer:

- Unit tests
- Widget tests
- Integration tests
- Manual child-user testing
- Real-device testing before release

## Release Principle

A smaller, polished release is better than a larger unfinished one.

Never delay stability for unnecessary features.

## Long-Term Goal

Build the world's leading platform for learning the Nepali language and culture, serving children, families, educators, and learners worldwide through high-quality educational experiences and sustainable software engineering.
