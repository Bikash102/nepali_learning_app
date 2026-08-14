# Master Technical Specification (MTS)
Version 1.0

## 1. System Overview

### Overall Architecture
Nepali Bhasha AI will be implemented as a modular, cloud-ready, offline-capable learning platform with:
- a Flutter-based client application for mobile, tablet, and web
- a backend API layer for content, user management, analytics, and AI services
- a content management system for lessons, media, stories, and assessments
- AI services for tutoring, recommendation, and speech interaction
- a scalable data platform for user progress, content, telemetry, and reports

### Core Engineering Philosophy
The platform will prioritize:
- maintainability
- modularity
- testability
- child-safe UX
- educational reliability
- secure and privacy-conscious design
- offline-first capabilities where appropriate

### System Boundaries
Core system boundaries include:
- client application boundary
- content and media boundary
- AI service boundary
- authentication and identity boundary
- analytics and observability boundary
- admin and CMS boundary
- payments and subscriptions boundary when introduced

### Major Components
- Flutter app client
- API gateway and backend services
- authentication and authorization services
- learning content services
- AI tutor and speech services
- CMS and content publishing services
- analytics pipelines
- notification services
- storage services for media and content
- monitoring and observability stack

### Data Flow
1. user interacts with Flutter app
2. client sends requests to backend services
3. backend validates identity and business rules
4. services retrieve or update curriculum content and learner progress
5. AI services provide tutoring or speech feedback
6. analytics and telemetry capture product behavior
7. content and progress are stored and synced

### Deployment Environments
- development
- QA
- staging
- production
- optional regional deployment for future growth

### High-Level Architecture Diagram

```text
[Flutter App / Web / Mobile / Tablet]
                │
                ▼
       [API Gateway / BFF]
                │
      ┌─────────┼───────────┐
      ▼         ▼           ▼
[Auth]   [Learning API]  [AI Services]
      │         │            │
      └─────────┼────────────┘
                ▼
        [Core Services / Content / Analytics / Notifications]
                │
      ┌─────────┼──────────────┐
      ▼         ▼              ▼
[Postgres] [Object Storage] [Search/Cache]
```

---

## 2. Technology Stack

### Frontend
Approved stack:
- Flutter for mobile, web, and tablet experiences
- Dart for application logic
- Riverpod or Bloc for state management
- go_router for navigation
- Material 3 design system

### Why Flutter
Flutter provides:
- single codebase for mobile and web
- strong UI consistency
- fast delivery for a product with rich interactive experiences
- good support for animation, accessibility, and custom UI

### Backend
Recommended architecture:
- modular backend services using a RESTful API layer with optional GraphQL for select use cases
- service-oriented architecture with clear domain boundaries
- containerized deployment with Kubernetes or managed containers

### Why this backend choice
A modular service architecture is suitable because the platform requires a clear separation between:
- learning services
- content services
- AI services
- analytics services
- admin services

### Database
Primary database:
- PostgreSQL for relational domain data

Supporting databases and stores:
- Redis for caching and session state
- object storage for audio, images, and media assets
- Elasticsearch or OpenSearch for content search and admin retrieval if needed

### Why this database choice
PostgreSQL is ideal for structured entities such as users, lessons, progress, competencies, and classroom data.

### Cloud Strategy
Recommended provider:
- AWS or Azure as primary cloud platform

### Why this choice
Both providers offer:
- scalable compute
- managed databases
- storage services
- AI service support
- observability tools
- global deployment options

### Storage
- object storage for audio, images, and videos
- CDN for fast media delivery
- local cache for offline media

### Analytics
- product analytics service for feature usage and funnel analysis
- event pipeline for telemetry
- privacy-aware event schema

### CI/CD
- GitHub Actions or similar
- automated lint, test, build, and deployment pipelines
- preview environments for feature branches

### Monitoring
- structured logging
- metrics dashboards
- alerting
- crash reporting

---

## 3. Application Architecture

### Module Structure

#### Core Module
Responsibilities:
- shared models
- common utilities
- platform abstractions
- configuration

Public interfaces:
- config provider
- app bootstrap
- environment helpers

Dependencies:
- utilities
- shared UI

Extension points:
- environment-specific adapters

#### Authentication Module
Responsibilities:
- sign-in/sign-out
- session management
- role-based access
- parent/child/teacher/admin separation

Public interfaces:
- AuthRepository
- SessionManager
- PermissionService

Dependencies:
- core
- API client

Extension points:
- social login or school SSO in later versions

#### Learning Module
Responsibilities:
- curriculum content
- lesson flow
- progress tracking
- competency updates

Public interfaces:
- LessonRepository
- ProgressRepository
- LearningPathService

Dependencies:
- content services
- AI recommendation service
- analytics

Extension points:
- new learning domains and activities

#### AI Module
Responsibilities:
- AI tutor interaction
- recommendation logic
- prompt orchestration
- grounding and safety

Public interfaces:
- TutorService
- RecommendationService
- PromptOrchestrator

Dependencies:
- learning module
- content services
- speech module

Extension points:
- new AI teaching modes and agents

#### Speech Module
Responsibilities:
- speech-to-text
- text-to-speech
- pronunciation analysis
- audio playback

Public interfaces:
- SpeechService
- PronunciationScorer
- AudioPlaybackService

Dependencies:
- media services
- AI services

Extension points:
- new pronunciation models and voice variants

#### Games Module
Responsibilities:
- game flow logic
- reward logic
- challenge generation
- session state

Public interfaces:
- GameEngine
- RewardService

Dependencies:
- learning module
- analytics

Extension points:
- new educational game formats

#### Culture Module
Responsibilities:
- cultural content presentation
- interactive learning activities
- cultural assessments

Public interfaces:
- CultureRepository
- CultureExperienceService

Dependencies:
- content services

Extension points:
- regional cultural pathways

#### CMS Module
Responsibilities:
- lesson editing
- media management
- review workflow
- publishing

Public interfaces:
- ContentManager
- MediaService
- PublishingService

Dependencies:
- storage
- API services

Extension points:
- localization and approvals

#### Analytics Module
Responsibilities:
- event collection
- reporting
- cohort insights
- learning dashboards

Public interfaces:
- AnalyticsTracker
- ReportingService

Dependencies:
- event pipeline
- backend services

Extension points:
- experiment framework and A/B testing

#### Payments Module
Responsibilities:
- subscription handling
- checkout
- entitlements

Public interfaces:
- SubscriptionService
- EntitlementService

Dependencies:
- auth
- billing provider

Extension points:
- school licensing and family plans

#### Notifications Module
Responsibilities:
- reminders
- progress alerts
- teacher/parent updates

Public interfaces:
- NotificationService

Dependencies:
- messaging services
- user preferences

Extension points:
- push, email, and in-app variants

#### Settings Module
Responsibilities:
- profile preferences
- accessibility options
- privacy controls
- notification preferences

Public interfaces:
- SettingsRepository

Dependencies:
- auth
- storage

Extension points:
- advanced parental controls

#### Offline Sync Module
Responsibilities:
- cache lessons
- sync local progress
- resolve conflicts

Public interfaces:
- SyncService
- OfflineQueue

Dependencies:
- storage
- networking

Extension points:
- conflict strategy refinement

#### Shared UI Module
Responsibilities:
- reusable components
- design system widgets
- shared screens

Public interfaces:
- AppButton
- LessonCard
- ProgressIndicator

Dependencies:
- theme system

Extension points:
- new design patterns and components

#### Utilities Module
Responsibilities:
- helpers
- formatting
- validators
- date/time and localization helpers

Dependencies:
- none or limited

---

## 4. Flutter Architecture

### Folder Structure
A recommended structure:

```text
lib/
  app/
    routes/
    theme/
    localization/
    bootstrap/
  core/
    constants/
    errors/
    utils/
    services/
  features/
    auth/
    learning/
    ai/
    speech/
    games/
    culture/
    cms/
    analytics/
    settings/
    offline/
  shared/
    widgets/
    components/
    design_system/
```

### State Management
Recommended approach:
- Riverpod for app-wide state and feature state
- provider-based service injection for repositories and use cases

### Navigation
- go_router for typed routing
- route guards for auth and role-based navigation

### Dependency Injection
- dependency injection container via Riverpod providers or service locator

### Theme System
- Material 3 theme
- dynamic theme support for age groups and accessibility

### Localization
- Flutter intl or ARB-based localization
- support for Nepali and English

### Asset Management
- central asset manifest
- versioned media bundles
- lazy loading for large assets

### Responsive Design
- mobile-first layout
- adaptive layout for tablets and web
- responsive breakpoints

### Platform Abstraction
- isolate platform-specific implementations for:
  - speech recognition
  - notifications
  - file access
  - secure storage

### Error Handling
- result types or sealed classes for predictable failures
- centralized logging and error reporting

### Coding Conventions
- use clear naming and folder organization
- avoid excessive abstraction
- keep feature code close to UI and domain logic

### Testing Conventions
- unit tests for services and domain logic
- widget tests for interaction and UI behavior
- integration tests for major user flows
- golden tests for design consistency

---

## 5. Backend Architecture

### Authentication
Implement:
- email/password or phone-based sign-in
- role-based authentication for child, parent, teacher, admin, and school roles
- token-based session management
- refresh token rotation

### Authorization
Use role-based and attribute-based access control for:
- child profiles
- parent visibility
- teacher class access
- admin content publishing

### API Gateway
Responsibilities:
- request routing
- auth enforcement
- rate limiting
- logging
- request tracing

### Business Services
Core services include:
- user service
- learning path service
- progress service
- achievement service
- subscription service

### Content Services
Responsibilities:
- lesson retrieval
- vocabulary retrieval
- story retrieval
- media metadata retrieval
- versioned content delivery

### AI Services
Responsibilities:
- tutor prompt orchestration
- recommendation generation
- speech processing
- content grounding service

### Media Services
Responsibilities:
- asset upload processing
- image/audio/video transformation
- CDN integration

### Notification Services
Responsibilities:
- push notification dispatch
- email reminders
- SMS where appropriate

### Reporting Services
Responsibilities:
- generate parent and teacher reports
- aggregate analytics summaries

### Background Jobs
Examples:
- content indexing
- recommendation recalculation
- reminder dispatch
- sync jobs
- media processing

### Administrative Tools
Admin dashboard for:
- user management
- content publishing
- analytics review
- incident response

---

## 6. Database Architecture

### Logical Model
Core entities include:
- users
- roles
- profiles
- lessons
- activities
- competencies
- progress records
- achievements
- vocabulary items
- stories
- audio assets
- assessment results
- conversation sessions
- notifications
- subscriptions
- classrooms

### Physical Model
- PostgreSQL as authoritative relational store
- Redis for transient caching
- object store for binary assets

### Relationships
Key relationships include:
- user to profile
- user to progress records
- lessons to competencies
- content assets to lessons
- achievement to user and lesson
- teacher to classroom to students

### Indexes
Design indexes for:
- lesson lookup by level and domain
- progress retrieval by user and lesson
- content search and filtering
- analytics event grouping

### Versioning
- content versioning
- schema versioning
- API versioning

### Migration Strategy
- use migration scripts with rollback support
- test migrations in staging before production

### Backup Strategy
- daily full backups
- point-in-time recovery where supported
- restore drills

### Offline Synchronization
- soft sync queue for local progress
- conflict resolution by timestamp and last-write-wins or domain-specific rules

### Conflict Resolution
- user progress conflicts resolved by merge rules
- content conflicts resolved by versioning and review

---

## 7. AI Architecture

### AI Tutor
Responsibilities:
- conversational support
- curriculum-guided tutoring
- child-safe responses
- feedback and encouragement

### Recommendation Engine
Responsibilities:
- next-best-activity selection
- personalized learning path updates
- progression suggestions

### Speech Intelligence
Responsibilities:
- speech-to-text conversion
- pronunciation scoring
- feedback generation
- voice activity state management

### Prompt Management
- versioned prompt library
- environment-based prompt selection
- evaluation tied to prompt versions

### Safety Layer
- prompt moderation guardrails
- age filtering
- unsafe content blocking
- parent/teacher controls

### Grounding Layer
- connect AI responses to approved curriculum, lesson content, and verified content store
- avoid unsupported factual claims

### Evaluation Pipeline
- offline eval set for educational correctness
- safety evaluation set
- regression and quality tests for prompt changes

### Model Orchestration
- support multiple model providers or fallback models
- cache repeated prompts and outputs where appropriate

### Caching Strategy
- cache deterministic or frequently repeated responses
- avoid caching unsafe or user-specific data

### Fallback Behavior
When AI services fail:
- show a safe fallback message
- reuse cached guidance where possible
- allow non-AI lesson flow to continue

---

## 8. Content Management System

### Lesson Editor
- create and edit lessons
- assign objectives, vocabulary, grammar targets, and assessments
- attach media and activities

### Story Editor
- build story content with narrative, audio, images, and comprehension prompts

### Audio Manager
- upload and manage audio assets
- assign voice metadata
- map audio to lessons and activities

### Image Manager
- manage images and illustrations
- assign alt text and licensing metadata

### Version History
- maintain version history for every content object

### Publishing Workflow
- draft → review → approved → published

### Review Workflow
- educational review
- language review
- content quality review
- accessibility review

### Localization Workflow
- translation and localization workflow for Nepali and English content

---

## 9. Offline-First Architecture

### Downloaded Lessons
Users can download lessons and media for offline use.

### Media Caching
- cache audio and images locally
- prioritize current and recent lessons

### Background Synchronization
- sync progress and content state when back online

### Conflict Handling
- use deterministic merge rules for progress and user data

### Low-Bandwidth Mode
- reduce media quality or present lightweight content under low bandwidth

### Recovery After Reconnect
- automatically retry sync jobs and recover gracefully from failures

---

## 10. Security Architecture

### Identity
- secure authentication and session management
- role-based identity model

### Encryption
- TLS for all network traffic
- encryption at rest for sensitive data

### Secrets Management
- central secret storage
- rotation policies
- access control

### Secure Storage
- secure local storage for tokens and user preferences
- protect against leakage on device

### API Protection
- rate limiting
- request validation
- authentication and authorization on all endpoints

### Audit Logs
- log admin actions, content changes, and security events

### Key Rotation
- rotate keys and credentials periodically

### Threat Modeling
- threat model all high-risk flows including login, child data, AI conversation, and payments

---

## 11. Performance Architecture

### Targets
- app startup under 3 seconds on supported devices
- lesson screen initial render under 1 second after warm start
- smooth 60fps interactions where appropriate
- memory usage within practical limits for mobile devices
- battery efficiency during audio playback and speech tasks
- small initial application footprint
- lazy load non-critical assets

### Performance Budgets
- initial JS or Dart bundle size target: keep app startup footprint efficient
- audio asset size optimized per lesson
- images compressed and cached
- content prefetch limited to current learning context

### Asset Optimization
- use compressed audio and image formats
- lazy load heavy assets
- streaming for large media where appropriate

---

## 12. Observability

### Structured Logging
- structured log format for requests, errors, and background jobs

### Crash Reporting
- capture app crashes and report with context

### Metrics
- app performance metrics
- backend request metrics
- AI latency metrics
- content delivery metrics

### Distributed Tracing
- trace request flow for AI calls, API calls, and sync flows

### Health Checks
- endpoint health checks
- service health dashboards

### Performance Dashboards
- product and engineering dashboards for error rates, latency, and usage trends

### Operational Alerts
- alert on spike in errors, slow response time, failed sync, or resource saturation

---

## 13. Quality Engineering

### Testing Pyramid

#### Static Analysis
- linting
- type checking
- code style checks

#### Unit Tests
- domain logic and service logic

#### Widget Tests
- screen and component interactions

#### Integration Tests
- service and storage interactions

#### End-to-End Tests
- onboarding, lesson flow, parent dashboards, and AI conversation flow

#### Golden Tests
- visual regression checks for key UI states

#### Accessibility Tests
- screen-reader and keyboard accessibility checks

#### Performance Tests
- startup, scroll, animation, and load-time tests

#### Security Tests
- auth, permission, and secret handling validation

---

## 14. CI/CD

### Branch Strategy
- main branch for production-ready code
- feature branches for development
- release branches for stable rollout

### Code Review Workflow
- required review for all production changes
- PR checklist covering tests, docs, and security impact

### Automated Testing
- tests run on every PR
- build verification for web and mobile targets where supported

### Build Pipeline
- linting
- formatting checks
- unit/widget/integration tests
- build artifacts generated automatically

### Release Pipeline
- publish to QA/staging first
- promote to production after sign-off

### Rollback Process
- restore previous release artifact or deployment version quickly

### Feature Flags
- support feature toggles for experiments and staged rollout

---

## 15. Deployment

### Development
- local development environment for engineers

### QA
- internal validation environment

### Staging
- near-production environment for release validation

### Production
- live environment with monitoring and alerting

### Disaster Recovery
- backup and restore strategy
- recovery runbooks

### Blue/Green Deployment
- support staged deployment for critical services

### Release Checklist
- tests passed
- content reviewed
- accessibility checked
- security reviewed
- rollout plan ready

---

## 16. Scalability

### Target Growth Plan
#### 100 users
- single-region deployment is sufficient

#### 10,000 users
- vertical scaling and basic redundancy

#### 100,000 users
- partitioned services and higher redundancy

#### 1 million users
- multi-region deployment and region-aware architecture

### Global Expansion
- region-aware content delivery
- localization pipeline
- data residency awareness where needed

### Multi-region Deployment
- independent deployment units for resilience and performance

---

## 17. Operations

### Monitoring
- uptime monitoring
- error tracking
- performance dashboards

### Incident Response
- incident commander process
- severity levels
- communication channels

### On-call Process
- rotate engineering ownership for critical services

### Maintenance
- dependency updates and patching schedule
- platform maintenance windows

### Upgrade Strategy
- planned upgrades with regression testing

### Dependency Management
- central inventory of dependencies
- security scanning and review for updates

---

## 18. Technical Debt Policy

### Code Quality Rules
- avoid unreviewed shortcuts in production code
- keep architecture consistent

### Refactoring Policy
- refactor when maintainability or readability degrades
- prioritize critical areas before major feature additions

### Deprecation Policy
- mark legacy features clearly before removal
- preserve compatibility where feasible

### Architecture Review Process
- major design changes require review and documentation

---

## 19. Future Extensibility

### AR/VR Learning
- support future immersive content through modular media abstractions

### Regional Languages
- localization layer for additional languages and dialects

### School LMS Integration
- API integration for learning management systems

### Advanced AI Models
- model abstraction layer to swap models over time

### Wearables
- optional integration with wearable devices for learning context or activity data

### Smart Classroom Devices
- classroom device onboarding and content delivery support

---

## 20. Implementation Roadmap

### Phase 1: Core Learning Platform
- auth and onboarding
- lesson flow
- progress tracking
- basic audio and content delivery
- initial Flutter architecture

### Phase 2: Content Platform
- CMS workflows
- media management
- review workflow
- content publishing and versioning

### Phase 3: Speech & AI
- speech recognition
- pronunciation scoring
- AI tutor alpha
- recommendation engine

### Phase 4: Schools
- teacher and school dashboards
- classroom administration
- reporting and assignments

### Phase 5: Global Ecosystem
- regional support
- broader AI features
- global content and deployment scaling

---

# Engineering Implementation Summary

## Recommended Architecture at a Glance
- Flutter client for mobile/web
- modular backend services
- PostgreSQL as relational database
- object storage for media
- AI services for tutoring and speech
- CI/CD pipeline with automated tests
- observability and security-first operations

## Key Implementation Principles
- build modularly
- keep learning features curriculum-driven
- ensure offline support
- protect child privacy and safety
- design for future scale

## Delivery Priority
Phase 1 should focus on a stable learning core before advanced AI and school features are introduced.
