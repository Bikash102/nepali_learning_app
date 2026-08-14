# 10 Data Models

## Purpose
This document defines a scalable data architecture for Nepali Bhasha AI that can support language learning, culture, games, AI tutoring, and future multilingual expansion without breaking the current Flutter app structure.

---

## 1. Complete Data Architecture

### Content hierarchy
The product should be organized around a reusable content hierarchy that can be queried, reviewed, and versioned consistently.

Course
↓
Level
↓
Unit
↓
Lesson
↓
Activity
↓
Learning Item

### Architectural principles
- Reusable: the same content objects should support lessons, quizzes, recommendations, and stories.
- Searchable: content should be queryable by skill, level, category, and language.
- Version controlled: each content update should preserve history and review state.
- Easy to update: content authors should be able to edit content without touching app code.
- Easy to review: every content item should have review status and metadata.

### Shared content envelope
Every content object should carry a common envelope of metadata:

- id
- parentId
- type
- locale
- status
- version
- createdAt
- updatedAt
- reviewStatus
- authorId
- tags
- difficulty
- ageGroup

This makes all content types consistent and easier to query.

---

## 2. Model Definitions

### 2.1 Course model
```dart
class CourseContent {
  final String id;
  final String title;
  final String description;
  final String locale;
  final String status;
  final int version;
  final List<String> levelIds;
}
```

### 2.2 Level model
```dart
class LevelContent {
  final String id;
  final String courseId;
  final String title;
  final String description;
  final String difficulty;
  final List<String> unitIds;
}
```

### 2.3 Unit model
```dart
class UnitContent {
  final String id;
  final String levelId;
  final String title;
  final String description;
  final List<String> lessonIds;
}
```

### 2.4 Lesson model
```dart
class LessonContent {
  final String id;
  final String unitId;
  final String title;
  final String objective;
  final String difficulty;
  final int estimatedMinutes;
  final List<String> activityIds;
  final List<String> prerequisiteLessonIds;
  final String locale;
  final String status;
  final int version;
}
```

### 2.5 Activity model
```dart
class ActivityContent {
  final String id;
  final String lessonId;
  final String type; // intro, listen, trace, quiz, story, speaking
  final String title;
  final List<String> learningItemIds;
  final String instruction;
}
```

### 2.6 Learning item model
```dart
class LearningItemContent {
  final String id;
  final String activityId;
  final String type; // letter, matra, word, sentence, story, quiz, culture
  final String referenceId;
}
```

---

## 3. Letter Data Model

### स्वर and व्यञ्जन support
The letter model must support both vowels and consonants in one unified structure.

```dart
class LetterContent {
  final String id;
  final String character;
  final String romanization;
  final String pronunciation;
  final String audio;
  final List<String> strokeOrder;
  final List<String> exampleWords;
  final String difficulty;
  final String lessonId;
  final String category; // vowel or consonant
  final String locale;
  final String status;
  final int version;
}
```

### Example values
- स्वर: अ, आ, इ, ई, उ, ऊ, ए, ऐ, ओ, औ, ऋ, अं, अः
- व्यञ्जन: क, ख, ग, घ, ङ, च, छ, ज, झ, ञ, ट, ठ, ड, ढ, ण, त, थ, द, ध, न, प, फ, ब, भ, म, य, र, ल, व, श, ष, स, ह, क्ष, त्र

---

## 4. Matra Data Model

This model should support the matra forms for a base letter, including the common forms shown in the requirement.

```dart
class MatraContent {
  final String id;
  final String baseLetter;
  final String matra;
  final String sound;
  final List<String> examples;
  final String audio;
  final String locale;
  final String status;
  final int version;
}
```

### Example values
- क + ा = का
- क + ि = कि
- क + ी = की
- क + ु = कु
- क + ू = कू
- क + े = के
- क + ै = कै
- क + ो = को
- क + ौ = कौ

---

## 5. Word Data Model

```dart
class WordContent {
  final String id;
  final String nepaliText;
  final String romanText;
  final String englishMeaning;
  final String category;
  final String image;
  final String audio;
  final String sentenceExample;
  final String difficulty;
  final List<String> relatedWords;
  final String locale;
  final String status;
  final int version;
}
```

### Notes
- Words should be searchable by meaning, category, and difficulty.
- Related words should support vocabulary expansion and review loops.

---

## 6. Sentence Model

```dart
class SentenceContent {
  final String id;
  final String sentence;
  final String translation;
  final String audio;
  final List<String> grammarTags;
  final String difficulty;
  final List<String> vocabularyUsed;
  final String locale;
  final String status;
  final int version;
}
```

### Purpose
- Supports reading practice and grammar instruction.
- Helps connect words to natural language use.

---

## 7. Story Model

```dart
class StoryContent {
  final String id;
  final String title;
  final String ageGroup;
  final String storyText;
  final String audio;
  final List<String> images;
  final List<String> vocabulary;
  final List<String> questions;
  final String cultureConnection;
  final String locale;
  final String status;
  final int version;
}
```

### Purpose
Stories should support comprehension, vocabulary review, and cultural understanding.

---

## 8. Culture Model

```dart
class CultureContent {
  final String id;
  final String title;
  final String description;
  final String location;
  final List<String> images;
  final String audio;
  final List<String> languages;
  final List<String> references;
  final String type; // festival, place, heritage, food, tradition, history
  final String locale;
  final String status;
  final int version;
}
```

### Supported categories
- Festivals
- Places
- Heritage
- Food
- Traditions
- History

---

## 9. Quiz Model

The quiz system should support multiple interaction types.

```dart
class QuizContent {
  final String id;
  final String question;
  final List<String> options;
  final String answer;
  final String difficulty;
  final String explanation;
  final String type; // multiple_choice, matching, listening, writing, speaking
  final String locale;
  final String status;
  final int version;
}
```

### Supported quiz types
- Multiple choice
- Matching
- Listening
- Writing
- Speaking

---

## 10. Progress Model

```dart
class LearningProgressSnapshot {
  final String userId;
  final String levelId;
  final List<String> lessonsCompleted;
  final int xp;
  final int stars;
  final List<String> weakAreas;
  final List<String> achievements;
  final DateTime lastUpdatedAt;
}
```

### Progress goals
- Track lesson completion and reward progress.
- Highlight weak areas for review.
- Support future adaptive recommendations.

---

## 11. Content Review System

### Workflow
Draft
↓
Language Review
↓
Audio Review
↓
Educational Review
↓
Published

### Review record model
```dart
class ContentReviewRecord {
  final String id;
  final String contentId;
  final String contentType;
  final String status; // draft, language_review, audio_review, educational_review, published
  final String reviewerId;
  final String notes;
  final DateTime updatedAt;
}
```

### Review rules
- Every content change must go through review before publication.
- Audio, language, and educational quality must be validated separately.
- Published content should remain immutable until a new version is created.

---

## 12. Localization Ready Design

### Localization strategy
The app should avoid hard-coded text by using locale-aware content entries.

```dart
class LocalizationEntry {
  final String key;
  final String locale;
  final String value;
}
```

### Supported languages
- Nepali
- English
- Future languages

### Localization rules
- Store UI strings separately from educational content.
- Store content in locale-specific fields or locale-specific documents.
- Use a consistent key-based system for reusable labels, prompts, and instructions.

---

## 13. Firebase Migration Plan

The data architecture should support a gradual migration path.

### Phase 1: Local JSON
- Keep content in structured JSON files under assets/content.
- Good for initial development and offline prototyping.
- Suggested file layout:
  - assets/content/courses.json
  - assets/content/levels.json
  - assets/content/units.json
  - assets/content/lessons.json
  - assets/content/letters.json
  - assets/content/matras.json
  - assets/content/words.json
  - assets/content/sentences.json
  - assets/content/stories.json
  - assets/content/cultures.json
  - assets/content/quizzes.json

### Phase 2: Local database
- Move content into an embedded local database such as Hive or sqflite for faster local access.
- Supports caching and offline-first behavior.
- Recommended for app startup and content synchronization.

### Phase 3: Firestore
- Store content in Firestore collections for authoring, versioning, review, and sync.
- Keep the repository layer stable so the UI does not need to change when storage changes.
- Recommended Firestore structure:
```text
courses/{courseId}
levels/{levelId}
units/{unitId}
lessons/{lessonId}
activities/{activityId}
letters/{letterId}
matras/{matraId}
words/{wordId}
sentences/{sentenceId}
stories/{storyId}
cultures/{cultureId}
quizzes/{quizId}
reviews/{reviewId}
users/{userId}/progress/{lessonId}
```

### Example Firestore document shape
```json
{
  "id": "letter-a",
  "character": "अ",
  "romanization": "a",
  "pronunciation": "ah",
  "audio": "audio/letters/a.mp3",
  "strokeOrder": ["start", "curve", "end"],
  "exampleWords": ["अमृत", "अनार"],
  "difficulty": "beginner",
  "lessonId": "lesson-alphabet-intro",
  "category": "vowel",
  "locale": "ne",
  "status": "published",
  "version": 1,
  "reviewStatus": "published"
}
```

---

## 14. Flutter Integration Plan

### Repository layer
The current Flutter project already uses a feature-based structure. The data architecture should fit into that model by extending the existing repositories and domain layer.

### Recommended integration points
- Extend the existing lesson and progress domain models.
- Introduce content repositories that load from JSON, local DB, or Firestore through the same interface.
- Keep the UI layer dependent on repository contracts, not concrete storage implementations.
- Replace the current hardcoded content source gradually without refactoring screens.

### Suggested implementation order
1. Introduce shared content metadata and version fields.
2. Add structured models for letters, words, sentences, stories, and quizzes.
3. Add a repository abstraction that can read from local JSON first.
4. Add review and localization support.
5. Migrate to Firestore once authoring and sync requirements are clear.

---

## 15. Future Scaling Strategy

### Scalability plan
- Keep content normalized so it can be reused across activities and lessons.
- Use IDs and references instead of embedding everything everywhere.
- Support multi-language content through locale-aware records.
- Make review and publishing explicit so content quality can scale with team growth.
- Plan for AI-assisted generation and personalization through structured content metadata.
- Keep repositories abstracted so storage can move from JSON to local DB to Firestore without changing the UI.

### Long-term goals
- Support multiple curricula and age bands.
- Add teacher and school content workflows.
- Power AI tutoring with structured vocabulary, grammar, and progress data.
- Expand to broader Nepali culture, literature, and community learning experiences.
- Add admin content tooling for lesson creation, uploads, review, and publishing.

---

## Summary
The recommended architecture is a layered, content-first system that keeps lesson data reusable, reviewable, and scalable. It fits the current Flutter app structure while preparing the product for future growth into a multilingual, AI-enabled learning platform.
