# Analytics, Adaptive Learning & Personalization Engine v1

## Purpose
This document defines a privacy-conscious learning intelligence system for Nepali Bhasha AI that improves learning through lightweight analytics, mastery tracking, adaptive recommendations, and future personalization.

---

## 1. Analytics Architecture

### Core principle
Analytics should improve learning, not merely collect data. Every event must support a learning purpose.

### Learning events to track
- Lesson started
- Lesson completed
- Letter practiced
- Word learned
- Quiz attempt
- Wrong answer
- Audio played
- Tracing completed
- Game completed

### Event design
Each event should contain:
- eventType
- lessonId
- timestamp
- optional metadata

This keeps the system simple and privacy-conscious.

---

## 2. Data Models

### LearningEventModel
```dart
class LearningEventModel {
  final String eventType;
  final String lessonId;
  final DateTime timestamp;
  final Map<String, dynamic> metadata;
}
```

### UserProfileModel
```dart
class UserProfileModel {
  final String userId;
  final String ageGroup;
  final String level;
  final int completedLessons;
  final int vocabularySize;
  final List<String> strengths;
  final List<String> weakAreas;
  final String learningSpeed;
  final List<String> preferredActivities;
}
```

### ProgressRepository
The existing progress repository remains the storage backbone for lesson progress and analytics-derived summaries.

---

## 3. Mastery and Progress Model

### Mastery categories
- Letter mastery
- Matra mastery
- Vocabulary mastery
- Reading level
- Pronunciation level

### Example
- क: 80% mastered
- कि: 40% needs practice

### Basic rule
Mastery should be derived from successful practice, repeated engagement, and completed lesson history rather than from a single event.

---

## 4. Recommendation Logic

### Recommendation inputs
- recent performance
- lesson difficulty
- history of completed or skipped activities
- weak areas and strengths

### Recommendation examples
- Review this letter
- Practice this word
- Try this game
- Read this story

### Recommendation engine behavior
A simple first version can use rules such as:
- if pronunciation is a weak area, recommend audio replay
- if few lessons are completed, recommend gentle review
- if vocabulary is growing, recommend a matching game
- if no clear signal exists, recommend short story reading

---

## 5. Spaced Repetition

### Basic review scheduling
- New word: practice today
- Review tomorrow
- Review after 3 days
- Review after 7 days

### Implementation rule
Review scheduling should be lightweight and driven by lesson completion and practice attempts rather than by complex prediction models.

---

## 6. Difficulty Adjustment

### Automatically adjust
- quiz difficulty
- word complexity
- reading level

### Rule of thumb
- if a learner succeeds repeatedly, increase difficulty slightly
- if a learner struggles consistently, reduce complexity and provide more review

---

## 7. Pronunciation Analytics

### Future support
- voice recording
- accuracy score
- improvement tracking

### Current approach
The first version should not require voice processing to be useful. It can still support future integration by storing readiness and preference data without collecting unnecessary audio by default.

---

## 8. Parent Dashboard Plan

### Parent-facing data
- learning time
- completed lessons
- new words learned
- areas needing support

### Parent dashboard design principle
Keep the data simple, encouraging, and actionable.

---

## 9. Teacher Analytics Plan

### Teacher-facing data
- class progress
- student comparison
- assigned lessons

### Use case
Teachers should receive broad, aggregated trends rather than detailed behavioral surveillance.

---

## 10. Gamification Connection

Analytics should inform:
- XP
- rewards
- badges
- challenges

### Rule
Gamification should support motivation and should never punish or shame the learner.

---

## 11. Technical Architecture

### Components
- LearningEventModel
- AnalyticsService
- RecommendationEngine
- ProgressRepository
- UserProfileModel

### Current integration point
The current Flutter app already has lesson progress persistence. The analytics layer should extend this instead of replacing it.

---

## 12. Privacy Plan

### Privacy principles
- minimal collection
- secure storage
- parent control
- data deletion

### Rules
- Do not store unnecessary personal or behavioral signals.
- Keep analytics limited to learning-relevant events.
- Provide a clear option to delete stored learner data.
- Keep sensitive data local unless a future backend is introduced.

---

## 13. Testing Plan

### Verify
- correct progress calculation
- recommendation accuracy
- data security

### Commands
- flutter analyze
- flutter test
