# 09 Technical Architecture

## Architecture Goal
The app should remain modular, maintainable, and easy to evolve as the product grows.

## Current Direction
The current project already uses a feature-based Flutter structure with separate domain, application, data, and presentation layers.

## Architectural Rules
- Keep UI code separate from educational logic.
- Use repositories and services as abstraction layers.
- Make instructional content data-driven where practical.
- Avoid feature coupling and unnecessary dependencies.

## Technology Stack Alignment
- Flutter for the mobile and web experience.
- Local repositories and services for core learning logic.
- Future support for cloud services, analytics, and AI integrations.
