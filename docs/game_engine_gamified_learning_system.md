# Game Engine & Gamified Learning System v1

## 1. Game architecture

### Design principles
- Every game must teach a clear learning objective.
- Rewards should reinforce learning, not replace it.
- Difficulty should adapt to age, skill, and performance.
- The design should stay reusable across letters, words, sentences, reading, and culture.

### Core components
- GameEngine: evaluates completion, scoring, XP, stars, and achievements.
- GameModel: a reusable data model for any game type.
- RewardService: handles daily goals and reward summaries.
- XPService: tracks learner level and progress to next level.
- AchievementService: detects and unlocks milestone badges.

---

## 2. Game list by level

### Level 1: अक्षर गाउँ
- Letter Matching
- Letter Finding
- Letter Puzzle

### Level 2: शब्द शहर
- Matra Match
- Image → Word
- Audio → Word

### Level 3: वाक्य संसार
- Sentence Arrange
- Missing Letter
- Word Scramble

### Level 4: कथा जंगल
- Story Adventure
- Memory Cards
- Reading Quest

### Level 5: नेपाल यात्रा
- Nepal Map Game
- Festival Match
- Heritage Discovery

---

## 3. Reward system

### Rewards
- XP for completion and quality of performance
- Stars for success and mastery
- Coins for effort and streak support
- Badges for milestones
- New characters and locations for story progression

### Design guardrails
- Avoid reward spam.
- Avoid endless loops that encourage tapping without thinking.
- Keep rewards tied to meaningful learning moments.

---

## 4. Data models

### GameModel
```dart
class GameModel {
  final String id;
  final String title;
  final String description;
  final String levelId;
  final String category;
  final String learningObjective;
  final String skillTag;
  final String difficulty;
  final int baseXp;
  final int baseStars;
  final int estimatedMinutes;
  final List<String> tags;
}
```

### GameResultModel
```dart
class GameResultModel {
  final String gameId;
  final bool completed;
  final int xpAwarded;
  final int starsAwarded;
  final int coinsAwarded;
  final List<String> achievementsUnlocked;
  final double levelProgress;
}
```

---

## 5. Flutter implementation plan

### MVP widgets
- GameCard
- PuzzleBoard
- ScoreDisplay

### Suggested future screens
- GameListScreen
- GamePlayScreen
- LevelMapScreen
- RewardSummaryScreen

---

## 6. MVP game priorities

### Priority 1
- Letter Matching
- Letter Finding
- Matra Match

### Priority 2
- Image → Word
- Audio → Word
- Sentence Arrange

### Priority 3
- Story Adventure
- Nepal Map Game
