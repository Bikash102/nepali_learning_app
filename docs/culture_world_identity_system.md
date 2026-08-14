# Culture World, Nepal Explorer & Identity Learning System v1

## Purpose
This document defines a child-friendly, culturally respectful system for teaching Nepal through geography, heritage, festivals, food, traditions, stories, and identity.

---

## 1. Nepal Explorer World

### Core regions
- Himalaya
- Hill
- Terai

### Learning focus
Children should explore:
- places
- people
- languages
- traditions
- nature

### Interaction model
The experience should feel like a gentle exploration of Nepal rather than a static information screen.

---

## 2. World Heritage System

### Included heritage locations
- Kathmandu Valley heritage sites
- Lumbini
- Chitwan National Park
- Sagarmatha National Park

### Each heritage entry should include
- name
- location
- history
- importance
- images
- audio story
- quiz

---

## 3. Famous Places

### Included examples
- Sagarmatha
- Pokhara
- Phewa Lake
- Mustang
- Annapurna region

### Content categories
- mountains
- lakes
- rivers
- cities
- national parks

---

## 4. Festival Learning

### Festival modules
- Dashain
- Tihar
- Teej
- Holi
- Buddha Jayanti
- Losar
- Chhath

### Each festival module should include
- story
- meaning
- food
- clothing
- activities
- vocabulary

---

## 5. Nepali Food Culture

### Food examples
- Dal Bhat
- Momo
- Sel Roti
- Gundruk
- Dhido

### Each food item should include
- images
- ingredients
- stories
- vocabulary

---

## 6. Traditional Life

### Topics to teach
- family values
- greetings
- respect language
- traditional clothing
- music
- dance
- arts

---

## 7. Language + Culture Connection

### Example
Word: दही

The system should connect the word to:
- meaning
- food culture
- sentence usage
- story connection

---

## 8. Culture Games

### Suggested game types
- map puzzle
- place matching
- festival matching
- food matching
- heritage quiz

---

## 9. Story Mode

### Story ideas
- a child visiting Nepal
- a village adventure
- a mountain journey

### Story goals
- connect places and culture to emotion
- make learning feel personal and memorable

---

## 10. Media System

### Supported media
- images
- illustrations
- audio narration
- video later

### Governance rule
All media should use properly licensed assets and maintain attribution records.

---

## 11. Culture Database Models

### CulturePlaceModel
```dart
class CulturePlaceModel {
  final String id;
  final String name;
  final String region;
  final String description;
  final String location;
  final List<String> images;
  final String audio;
  final List<String> languages;
  final List<String> references;
  final String category;
}
```

### FestivalModel
```dart
class FestivalModel {
  final String id;
  final String title;
  final String story;
  final String meaning;
  final List<String> food;
  final List<String> clothing;
  final List<String> activities;
  final List<String> vocabulary;
  final List<String> images;
  final String audio;
  final String region;
}
```

### FoodModel
```dart
class FoodModel {
  final String id;
  final String name;
  final String description;
  final List<String> ingredients;
  final String story;
  final List<String> words;
  final List<String> images;
  final String audio;
  final String region;
}
```

### TraditionModel
```dart
class TraditionModel {
  final String id;
  final String title;
  final String description;
  final List<String> examples;
  final List<String> images;
  final String audio;
  final String region;
}
```

### HistoryModel
```dart
class HistoryModel {
  final String id;
  final String title;
  final String summary;
  final String period;
  final String significance;
  final List<String> images;
  final String audio;
  final List<String> references;
}
```

---

## 12. Flutter Implementation Plan

### UI screens
- CultureHomeScreen
- NepalMapScreen
- HeritageCard
- StoryViewer
- CultureQuiz

### UX principles
- calm and inviting visuals
- child-friendly text
- simple navigation
- strong connection between culture and language

---

## 13. Quality Control

### Verify
- historical accuracy
- cultural respect
- child suitability
- copyright compliance

### Review rule
Cultural content should be reviewed by a human with relevant subject-matter knowledge before publication.
