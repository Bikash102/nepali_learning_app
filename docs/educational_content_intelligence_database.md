# Educational Content Intelligence Database

## 1. System purpose
The Educational Content Intelligence Database is the core content backbone for Nepali Bhasha AI. It supports:
- language learning
- AI tutor experiences
- educational games
- cultural content
- analytics and personalization
- offline learning

The system should be designed so content can grow from a small MVP into a large multilingual learning platform without rewriting the app architecture.

---

## 2. Core design principles

### Content-first architecture
Content should live in structured, reusable data models rather than being hardcoded into UI components.

### Modular content model
Each content unit should be reusable across lessons, games, quizzes, AI prompts, and analytics.

### Offline-ready
The database and content structure must support local storage and offline access.

### Analytics-aware
Every content element should be traceable so learning outcomes and engagement can be measured.

### AI-ready
The content model must support personalization, tutoring, and dynamic teaching flows.

---

## 3. Main content domains

### Language learning content
Includes:
- letters and sounds
- vowels and consonants
- words and phrases
- grammar basics
- pronunciation patterns
- sentence patterns
- reading and comprehension content

### Game content
Includes:
- matching games
- memory games
- puzzles
- word-building games
- quiz games
- reward logic and progress hooks

### Culture content
Includes:
- festivals
- heritage stories
- traditions
- geography
- daily life
- local context and cultural examples

### Tutor content
Includes:
- prompts
- conversation topics
- hint patterns
- feedback rules
- explanation templates
- personalization rules

### Analytics content
Includes:
- learner interaction events
- progression states
- learning insights
- experiments and content effectiveness signals

---

## 4. Core database entities

### 1. Lesson
A lesson is the main instructional unit.

Fields:
- id
- slug
- title
- topic
- level
- language
- objective
- description
- prerequisiteLessonIds
- contentGroupIds
- activityIds
- rewardIds
- estimatedDuration
- difficulty
- isActive
- createdAt
- updatedAt

### 2. ContentGroup
Represents a grouped set of learning assets used in a lesson.

Fields:
- id
- type
- title
- items
- order
- learningGoal

### 3. Letter
Represents a Nepali letter or character.

Fields:
- id
- script
- unicode
- transliteration
- audioAssetId
- exampleWordIds
- imageAssetId
- difficulty
- category

### 4. Word
Represents a vocabulary item.

Fields:
- id
- nepaliText
- romanization
- englishMeaning
- audioAssetId
- imageAssetId
- sentenceExample
- difficulty
- category
- relatedLetterIds
- relatedLessonIds

### 5. Phrase
Represents a short phrase or sentence structure.

Fields:
- id
- text
- translation
- audioAssetId
- lessonId
- difficulty

### 6. Activity
Represents a learning interaction such as quiz, trace, matching, or speaking prompt.

Fields:
- id
- type
- prompt
- answerKey
- options
- hints
- feedback
- rewardPoints
- difficulty
- relatedContentIds

### 7. AudioAsset
Represents pronunciation or narration audio.

Fields:
- id
- assetPath
- provider
- voiceType
- language
- duration
- metadata
- checksum

### 8. ImageAsset
Represents lesson, word, or cultural imagery.

Fields:
- id
- assetPath
- altText
- source
- license
- category

### 9. GameDefinition
Represents a reusable game experience.

Fields:
- id
- name
- type
- rules
- contentIds
- difficulty
- rewardModel

### 10. CultureModule
Represents a cultural learning module.

Fields:
- id
- title
- category
- description
- relatedWords
- relatedLessons
- mediaIds

### 11. TutorPromptTemplate
Represents reusable tutor instructions or prompts.

Fields:
- id
- topic
- promptText
- intent
- language
- version
- reviewStatus

### 12. AnalyticsEventDefinition
Defines events that can be recorded for learning analysis.

Fields:
- id
- eventName
- category
- description
- requiredFields

---

## 5. Relationship model
The database should support relationships between the main entities:
- lessons contain activities and content groups
- letters connect to words and examples
- words connect to lessons and culture modules
- activities connect to rewards and outcomes
- games connect to content packages and lesson progression
- tutor prompts connect to lessons and learner profiles
- analytics events connect to lessons, activities, and user progress

This relational structure enables personalization and deep insight without duplicating content.

---

## 6. Data storage strategy

### Option A: Local-first content database
Use a local database for the initial app release.

Benefits:
- simple offline support
- fast loading
- good for early MVPs

Recommended for:
- private beta
- early learning content
- offline-friendly use

### Option B: Cloud-backed content service
Introduce a remote content service once the number of lessons and assets grows.

Benefits:
- easier content updates
- centralized management
- smoother scaling

Recommended for:
- public launch
- frequent content updates
- multiple languages and markets

### Best approach
Use a hybrid model:
- local cache for core content
- remote sync for updates and new lessons
- content versioning for safe deployment

---

## 7. Offline learning support
The database must support offline use by ensuring:
- core lessons are packaged locally
- audio assets can be downloaded or bundled
- images are cached when needed
- user progress is stored locally and synced later
- content updates can be installed without breaking the app

### Offline requirements
- lightweight content access layer
- caching strategy for media
- manifest-based content packaging
- versioning and rollback support

---

## 8. AI tutor integration layer
The content database should feed the AI tutor with structured educational context.

### AI tutor needs
- lesson objectives
- vocabulary and phrase sets
- pronunciation guidance
- answer expectations
- cultural context
- safe explanation patterns

### AI integration design
The AI layer should not invent content from thin air. It should rely on structured, reviewed content from the database and use tutor prompts with guardrails.

---

## 9. Games integration layer
Games should be built on top of the same content system rather than separate standalone content.

### Example
A word matching game can pull from:
- a curated word list
- audio assets
- images
- lesson context
- reward logic

This ensures consistency across learning, games, and analytics.

---

## 10. Analytics and personalization layer
The database should support:
- lesson completion tracking
- activity results
- vocabulary mastery signals
- difficulty adjustment
- personalized recommendations
- experiment tracking

### Recommended analytics events
- lesson_started
- lesson_completed
- activity_completed
- word_practiced
- audio_replayed
- game_played
- game_completed
- content_skipped
- content_recommended

---

## 11. Content authoring workflow
A scalable authoring system should support:
- content creation by educators and creators
- review before publication
- asset linking to words and lessons
- versioning and rollback
- moderation for cultural and accuracy checks

### Recommended workflow
1. create content draft
2. attach audio and images
3. link to lesson and topic
4. review for correctness and safety
5. publish to content package
6. deploy to app and sync to device

---

## 12. Content scaling plan

### Phase 1: MVP content system
- letters
- basic words
- basic lessons
- simple quizzes
- audio and image references

### Phase 2: Growth content system
- 100 lessons
- 500 words
- lesson progression
- basic games
- analytics events

### Phase 3: Scale content system
- 1000+ words
- culture modules
- tutor prompts
- personalization logic
- offline content bundles

### Phase 4: Ecosystem content system
- multiple content tracks
- multiple languages and age groups
- community-created learning content
- advanced recommendation systems

---

## 13. Recommended implementation approach

### Preferred architecture
Build a layered content system with:
- a content schema layer
- a repository layer for loading content
- a cache layer for offline access
- a service layer for gameplay and tutor integration
- an analytics layer for tracking outcomes

### Technical recommendation
Use a local database model first, such as:
- SQLite or a similar local persistence layer
- structured JSON or serialized content packages where appropriate
- clear content versioning and manifest files

This keeps the system simple while still being scalable.

---

## 14. Key success criteria
The content intelligence database will be successful when it can:
- support thousands of lessons and content items
- connect language learning, games, tutor experiences, and culture modules
- work offline and online
- provide analytics for learning improvement
- allow new content to be added without major code changes
