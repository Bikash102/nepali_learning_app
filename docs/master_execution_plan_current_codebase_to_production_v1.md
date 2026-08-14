# Master Execution Plan: Current Codebase → Production Product v1

## 1. Current code audit

### What exists
The current foundation already shows strong signs of a well-structured Flutter app with a learning-oriented domain model. The project appears to include:
- a feature-based Flutter architecture under the learning feature
- lesson and progress domain models
- content and progress repository structures
- a growing set of domain models for games, parent/teacher workflows, and analytics
- starter presentation screens and service-layer scaffolding
- documentation for product, architecture, and product expansion

### What is missing
The current codebase still needs a stronger end-to-end learning experience before it can be considered production-ready. The biggest gaps are:
- a fully complete and polished alphabet learning flow
- a robust matra engine for vowel combinations
- a complete tracing and writing practice system
- a scalable vocabulary database and content pipeline
- reusable lesson flows that connect learning, practice, game, review, and reward
- complete testing across lesson flows, audio, and persistence
- production-ready analytics, security, and performance hardening

### What needs improvement
The following areas need the most attention before expansion:
- architecture stabilization for the core learning features
- navigation flow clarity for lessons and progression
- content model completeness for words, audio, images, and sentence examples
- audio asset management and playback reliability
- test coverage for the learning experience
- persistence and progress reliability across app sessions
- packaging and deployment readiness for beta and production

---

## 2. Feature priority list

### Highest priority: foundation learning loop
1. Complete स्वर system
   - include अ, आ, इ, ई, उ, ऊ, ऋ, ए, ऐ, ओ, औ
   - each letter should have: letter card, audio, example word, image

2. Complete व्यञ्जन system
   - include क, ख, ग, घ, and the rest of the consonant set
   - each should support audio, examples, and practice

3. Build matra engine
   - support forms such as का, कि, की, कु, कू, के, कै, को, कौ

### Next priority: writing and practice
4. Build tracing engine
   - letter tracing
   - stroke order
   - writing feedback
   - practice mode
   - support touch, tablets, and different screen sizes

### Next priority: vocabulary and lesson system
5. Build vocabulary engine
   - create a word database with Nepali, Romanization, English meaning, image, audio, and sentence
   - target first 500 words

6. Build lesson engine
   - reusable lesson structure with introduction, learn, practice, game, review, reward

### Next priority: engagement and scale
7. Add first game collection
   - letter matching
   - word matching
   - memory cards
   - puzzle

8. Scale content
   - 100 lessons
   - 1000 words
   - audio library
   - culture modules

### Later priority: AI and ecosystem
9. Add AI layer
   - AI Tutor
   - voice conversation
   - pronunciation feedback
   - only after strong content foundation is stable

10. Add culture world
   - Nepal map
   - heritage
   - festivals
   - stories

---

## 3. Development timeline

### Phase 0: Foundation stabilization (Weeks 1-2)
Focus:
- stabilize architecture
- review navigation and lesson flow
- audit content and progress persistence
- define a clean lesson model and content schema

Deliverables:
- stable app navigation
- consistent lesson data model
- reliable progress storage
- test baseline for core flows

### Phase 1: Core language foundation (Weeks 3-6)
Focus:
- complete स्वर and व्यञ्जन lesson content
- add audio playback and example words
- create reusable letter card UI

Deliverables:
- complete alphabet learning module
- letter audio and example content
- initial quiz flow

### Phase 2: Writing and tracing engine (Weeks 7-10)
Focus:
- build tracing practice
- add feedback and success states
- support multiple screen sizes and devices

Deliverables:
- functional writing practice experience
- visible feedback for learner improvement

### Phase 3: Vocabulary engine (Weeks 11-14)
Focus:
- create word database structure
- add images, audio, and sentence support
- connect vocabulary to lessons

Deliverables:
- first 500-word vocabulary system
- word learning experience inside lessons

### Phase 4: Lesson engine and progression (Weeks 15-18)
Focus:
- build reusable lesson structure
- connect learn, practice, game, review, reward
- implement progression and completion logic

Deliverables:
- working lessons with consistent flow
- progress accumulation and completion states

### Phase 5: First game collection (Weeks 19-22)
Focus:
- build first lightweight games
- make learning playful without sacrificing clarity

Deliverables:
- letter matching
- word matching
- memory cards
- puzzle

### Phase 6: Content scale (Weeks 23-30)
Focus:
- publish 100 lessons
- grow vocabulary to 1000 words
- add audio library and culture modules

Deliverables:
- broad learning content foundation
- more complete content experience

### Phase 7: AI layer (Weeks 31-36)
Focus:
- add AI Tutor and pronunciation support
- keep it assistive, not overcomplicated

Deliverables:
- first AI-guided learning support

### Phase 8: Culture world (Weeks 37-40)
Focus:
- add Nepal map, heritage, festivals, and stories

Deliverables:
- cultural learning experience linked to language learning

### Phase 9: Production quality (Weeks 41-44)
Focus:
- testing
- security
- performance
- analytics
- release preparation

Deliverables:
- stable beta and release candidate

### Phase 10: Launch (Weeks 45-48)
Focus:
- beta testing
- app store readiness
- marketing and community launch

Deliverables:
- production-ready v1 launch

---

## 4. Engineering tasks

### Architecture
- stabilize the existing Flutter structure
- define reusable domain models for lessons, letters, words, and progress
- keep feature boundaries clear and maintainable

### Navigation and UX
- ensure lesson flow is simple and consistent
- support both mobile and tablet layouts
- create a clear progression path from alphabet to vocabulary

### Audio system
- implement robust audio loading and playback
- support replay, pause, and stopping reliably
- ensure audio assets are organized and versioned

### Data and persistence
- build a dependable content repository
- store progress securely and predictably
- support future sync and offline behavior

### Testing
- add unit tests for lesson logic and progress logic
- add widget tests for letter cards, quiz flow, and games
- add integration tests for end-to-end learning flows

### Performance and quality
- optimize assets and UI rendering
- reduce unnecessary rebuilds
- improve startup time and memory usage

### Security and analytics
- protect learner data
- implement privacy-safe analytics events
- log meaningful learning events without over-collecting data

---

## 5. Content tasks

### Alphabet content
- create complete vowel content
- create complete consonant content
- add audio, example words, and images for each letter

### Vocabulary content
- create first 500 words
- include Nepali, Romanization, English meaning, image, audio, and sentence

### Lesson content
- create 100 lessons using a consistent structure
- connect each lesson to learning outcomes and practice

### Game content
- define game prompts and reward logic
- ensure games reinforce the lesson content

### Culture content
- create culture modules for festivals, heritage, daily life, and stories

---

## 6. Launch readiness checklist

### Product readiness
- core learning loop works end to end
- alphabet, vocabulary, and quiz flows are stable
- progress tracking works reliably
- basic games are enjoyable and not buggy

### Technical readiness
- app builds successfully
- tests pass for core user flows
- performance is acceptable on target devices
- analytics and crash tracking are active
- secure storage and permissions are handled properly

### Content readiness
- all lessons are reviewed for correctness
- audio quality is approved
- vocabulary and examples are accurate
- culture content is reviewed for respectful presentation

### User testing readiness
- beta test plan is prepared
- user feedback collection is ready
- privacy and consent flow is in place

### Launch readiness
- app store assets and descriptions are prepared
- support and community channels are ready
- initial marketing and outreach plan exists
- team roles and release ownership are defined

---

## Recommended execution principle
Do not expand into AI Tutor, culture world, or ecosystem features until the core learning product is stable, useful, and tested by real learners.
