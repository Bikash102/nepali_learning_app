# Current Codebase Audit, Engineering Review & Next Coding Tasks v1

## 1. Codebase health report

### Overall assessment
The current project shows a promising foundation for a Flutter-based educational product. The codebase appears to be moving in a structured direction with domain-focused models, reusable services, and feature-oriented scaffolding. The project is not yet production-ready, but it has the right building blocks for a strong v1.

### Health summary
- Architecture: promising but still needs consolidation
- Feature completeness: partially complete
- Learning experience readiness: moderate
- Test coverage: needs expansion
- Performance readiness: needs validation
- Production readiness: early stage

### Main strengths
- feature-based organization is present
- domain models and service layers are being introduced
- content and progress concepts are already separated logically
- documentation is becoming mature and structured

### Main risks
- core user flows are not yet fully end-to-end
- the app may still be too conceptual in some parts
- audio, tracing, and lesson flow need stronger integration
- production hardening has not yet fully begun

---

## 2. Architecture review

### Project structure review
The structure appears to follow a modern Flutter organization pattern with:
- lib/features for feature-led modules
- lib/core for shared infrastructure
- lib/services for supporting services
- lib/models for shared data models
- lib/repositories for data access
- lib/widgets for reusable UI building blocks
- assets for images, audio, and other media

### Architecture quality
The architecture is moving in the right direction. The main positive sign is that the code is being organized around actual product concerns rather than just screen-level UI files.

### Recommended architecture improvements
1. Consolidate feature boundaries
   - make sure each feature owns its own domain, application, data, and presentation layers
2. Reduce cross-feature dependencies
   - avoid one feature depending heavily on another unless truly shared
3. Define shared core abstractions
   - navigation, persistence, analytics, audio, and content services should be centralized
4. Keep UI and business logic separated
   - presentation screens should not contain too much business logic
5. Introduce clear module contracts
   - define what each feature must expose to others

### Naming consistency
The naming appears mostly reasonable, but the project would benefit from stricter consistency around:
- repository naming
- service naming
- model naming
- screen naming
- feature folder naming

### Separation of concerns
The project is gradually improving separation of concerns, but it still needs a stronger distinction between:
- domain logic
- application services
- presentation widgets
- data access code

---

## 3. Completed features

### Likely completed or partially completed
- foundational Flutter project structure
- lesson-related domain model scaffolding
- progress tracking scaffolding
- learning content repository foundation
- game model and engine scaffolding
- parent and teacher ecosystem model scaffolding
- analytics and reward service scaffolding
- documentation structure for major product systems

### Feature status classification

#### Authentication
- Status: Missing or not yet fully implemented
- Notes: No evidence of a complete secure auth flow in the current description

#### Navigation
- Status: Partially completed
- Notes: structure exists, but full app flow needs validation

#### Home screen
- Status: Partially completed
- Notes: likely scaffolded but not fully productized

#### Learning path
- Status: Partially completed
- Notes: content and progress foundation exists, but full guided curriculum is still incomplete

#### Lessons
- Status: Partially completed
- Notes: lesson model exists, but content coverage and full UX need completion

#### Cards
- Status: Partially completed
- Notes: likely used in basic lesson or quiz UI

#### Audio system
- Status: Partially completed
- Notes: audio concepts exist but need robust integration and asset management

#### Progress tracking
- Status: Partially completed
- Notes: progress repository present, but should be validated end to end

#### Games
- Status: Partially completed
- Notes: game engine and models exist, but first playable collection not yet complete

#### Tracing
- Status: Missing or early stage
- Notes: handwriting and tracing support is not yet clearly complete

#### AI preparation
- Status: Partially completed
- Notes: architecture and planning exist, but full AI tutor integration is not yet built

---

## 4. Flutter quality review

### Flutter analysis
The current project likely needs a full analyzer pass. Based on prior context, there have been analyzer issues and failed run attempts, so the codebase should be treated as not yet fully clean.

### What to review
- flutter analyze output
- flutter test results
- warnings and deprecations
- unused imports and dead code
- dependency health

### Expected quality issues
The following are likely to be common at this stage:
- analyzer warnings from new scaffolded code
- unused services or placeholder widgets
- missing tests for recently added features
- dependency bloat from early experimentation
- incomplete feature wiring causing runtime issues

### Recommended actions
- run flutter analyze and fix all errors first
- run flutter test and bring the suite to a reliable state
- remove experimental or unused files that do not contribute to the v1 experience
- review dependencies and keep the package set minimal and purposeful

---

## 5. State management review

### Current approach
The project appears to be leaning toward a layered architecture with domain models and service classes rather than a heavy state management framework. This is a good direction for a product focused on education and content delivery.

### Evaluation
For the current scale, a simpler approach is appropriate, but it should remain intentional.

### Recommended state management direction
- use a lightweight state management approach for UI state
- keep business state inside services or feature controllers where appropriate
- avoid over-engineering with too many providers or controllers early
- plan for future AI integration by keeping state transitions explicit and manageable

### Future AI integration concerns
AI features will require:
- asynchronous state handling
- streaming or partial response states
- clear loading and error states
- separation between content state and assistant state

So the current state architecture should be designed to handle asynchronous workflows cleanly.

---

## 6. Data architecture review

### Models to review
- lesson model
- word model
- audio model
- progress model
- culture model

### Recommended future data structure
A scalable structure should separate:
- content models
- learning state models
- user profile models
- analytics event models

### Suggested structure
#### Content layer
- Lesson
- Word
- AudioAsset
- ImageAsset
- QuizItem
- Activity

#### Progress layer
- LearningProgress
- LessonCompletion
- ActivityResult
- StreakState

#### User layer
- UserProfile
- ParentProfile
- ClassroomProfile

#### Analytics layer
- AnalyticsEvent
- LearningInsight
- ExperimentResult

### Recommendation
Use a structured local-first content model first, then introduce sync and cloud storage later. This is ideal for a learning app that must work reliably and support offline use.

---

## 7. Content system review

### Current state
The project already has a content repository concept and lesson models, which is a very good start.

### Evaluation
The current content architecture should be evaluated for its ability to support thousands of lessons.

### Recommended improvements
- use a content schema that supports metadata and relationships
- separate content from presentation
- ensure lessons can be authored without changing app code
- keep audio and images linked through stable asset identifiers
- prepare the system for remote content loading in the future

### Best direction
Move from hardcoded content toward a structured content package or content registry model. This will make expansion much easier.

---

## 8. Audio system review

### Current state
The audio layer is present conceptually, but it needs to become more robust and production-ready.

### What to improve
- organize audio files by lesson and letter
- support lazy loading and caching
- ensure playback is reliable across devices
- prepare for offline access where possible
- build a clear abstraction for audio playback services

### Future preparation for native Nepali AI voice
The app should design the audio layer so that:
- local assets and remote assets can both be used
- audio can be swapped between human voice and AI voice
- voice style and language can be configured later

---

## 9. Tracing system review

### Current state
Tracing support appears to be missing or incomplete. This is a major product gap because handwriting practice is important for early literacy.

### Evaluation
The current system likely needs a formal handwriting engine if the app wants to offer a strong tracing experience.

### Recommended direction
Implement a tracing engine that supports:
- stroke order guidance
- stroke recognition
- simple feedback on correctness
- clear visual states for success and retry

### Advanced recommendation
A more advanced handwriting engine can later support:
- pressure sensitivity
- different writing styles
- handwriting accuracy scoring
- practice progression

---

## 10. Performance review

### Areas to review
- app startup time
- memory usage
- image and audio loading
- animation smoothness
- device compatibility

### Likely performance concerns
- heavy asset loading
- too many rebuilds during content navigation
- large images or unoptimized audio
- inefficient list rendering for lessons or vocabulary

### Recommended improvements
- lazy-load content screens
- compress assets where possible
- keep animations subtle and purposeful
- test on lower-end devices and browsers where relevant

---

## 11. Security review

### Areas to review
- API keys
- Firebase rules
- local storage
- user data

### Recommendations
- keep secrets out of app source
- use secure storage patterns for sensitive values
- ensure child-related data is protected and minimized
- review any third-party services before public launch

### Key principle
Child-facing apps must be especially careful about privacy, consent, and data minimization.

---

## 12. Technical debt

### Quick fixes
- fix analyzer issues and test failures
- remove unused or placeholder code
- clean up inconsistent naming and folder structure
- stabilize lesson and progress flows

### Refactoring needs
- unify content models and repositories
- formalize shared services for audio, persistence, and analytics
- improve feature boundaries
- make the UI testable and less coupled to implementation details

### Future risks
- the product may grow faster than the architecture if content and UI logic remain tightly coupled
- AI features may become harder to integrate if state and data flows are not prepared early
- content expansion could become slow if lessons are still hardcoded or manually managed

---

## 13. Next coding sprint

### Sprint 1: Immediate tasks
Priority goals:
- stabilize the codebase
- make the core learning loop reliable
- reduce technical debt

Tasks:
1. run flutter analyze and fix all blocking issues
2. run flutter test and repair failing tests
3. review and clean the current lesson flow
4. make progress persistence reliable
5. stabilize audio playback and asset loading
6. define a consistent content schema for letters, words, and lessons

### Sprint 2: Feature expansion
Priority goals:
- build core learning functionality that users can actually use

Tasks:
1. complete the स्वर system
2. complete the व्यञ्जन system
3. implement the matra engine
4. add tracing and writing practice
5. add first vocabulary content set
6. connect content to lessons and quizzes

### Sprint 3: Production preparation
Priority goals:
- make the app launch-ready

Tasks:
1. add stronger test coverage
2. optimize performance and reduce memory issues
3. harden security and privacy handling
4. add analytics and basic crash reporting
5. prepare beta testing and release workflow

---

## 14. 90-day engineering roadmap

### Days 1-30: Stabilize and build the core loop
- fix analyzer and test issues
- stabilize app navigation and lesson flow
- implement the alphabet foundation
- add audio and progress systems
- prepare reusable content models

### Days 31-60: Expand learning features
- finish the matra engine
- add tracing and writing practice
- add first vocabulary set
- build the first reusable lesson engine
- ship a basic game collection

### Days 61-90: Production hardening
- improve performance and asset management
- add stronger tests and reliability checks
- prepare privacy, analytics, and release infrastructure
- run internal beta testing and collect feedback

---

## Recommended engineering principle
The app should prioritize a strong, reliable learning core before adding advanced AI or ecosystem features. A polished foundational experience will produce better product value and make future expansion easier.
