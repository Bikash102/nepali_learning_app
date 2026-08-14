# Developer Guide

## Local development

- Run `flutter pub get` after pulling dependencies.
- Run `flutter analyze` for static validation.
- Run `flutter test` for automated coverage.
- Use `flutter run -d web-server --web-port=3000` for local web preview.

## Project structure

- lib/features/learn: lesson engine, alphabet engine, word builder, stories, culture, adaptive learning, CMS.
- lib/features/profile: parent and family experience.
- lib/features/education_platform: teacher and classroom experiences.
- lib/features/voice: voice practice and pronunciation feedback.
- lib/features/platform: production scaffolding for roles, sync, analytics, and Firestore integration.

## Production expectations

- Keep learning features offline-first.
- Do not block core learning on cloud sync.
- Route all cloud access through repository abstractions.
- Keep child privacy and minimal data collection as a default.
