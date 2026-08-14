# Child-Friendly UX Design System & Mobile Interface Architecture v1

## 1. UX architecture

### Design philosophy
- simple
- friendly
- playful
- educational
- trustworthy

### Principles
- prioritize child understanding over complexity
- make learning feel safe and rewarding
- keep screens calm and uncluttered
- reduce cognitive load with clear progress and strong feedback
- make core actions obvious and large

### Experience goals
- children should succeed in the first few minutes
- learning should feel joyful, not overwhelming
- every screen should support comprehension and confidence

---

## 2. Screen flow

### Onboarding flow
Welcome
↓
Choose learner profile
↓
Select age level
↓
First mini lesson
↓
First reward

### Home screen flow
- current lesson
- progress
- daily goal
- rewards
- continue button

### Learning path flow
अक्षर गाउँ
↓
शब्द शहर
↓
वाक्य संसार
↓
कथा जंगल
↓
नेपाल यात्रा

### Lesson screen flow
- large learning object
- audio button
- animation
- practice button
- reward feedback

---

## 3. Design system

### Colors
- soft sky blue for calm learning spaces
- warm orange for action and encouragement
- gentle green for success and reward
- soft purple for story and culture sections
- neutral light backgrounds for readability

### Typography
- rounded, friendly typefaces
- large sizes for child readability
- strong contrast for clarity
- short, simple text labels

### Spacing
- generous padding around key actions
- clear separation between cards and sections
- enough breathing room to avoid clutter

### Buttons
- large tap targets
- rounded corners
- strong visual feedback on press
- simple labels such as Continue, Listen, Try, Next

### Cards
- soft shadows or subtle borders
- clear image and text hierarchy
- consistent padding and spacing

### Icons
- simple, recognizable shapes
- minimal visual noise
- support for both text and icon-based navigation

### Animations
- short and lightweight
- celebratory for success
- subtle for progression and feedback

---

## 4. Component library

### Core components
- AppShell
- HomeHeader
- LearningJourneyCard
- LessonHeroCard
- AudioButton
- RewardBadge
- ProgressRing
- ActionButton
- CharacterGuideBubble
- FlashCard
- RewardCelebrationView
- BottomNavBar

### Reusable patterns
- onboarding card
- lesson completion card
- reward celebration card
- practice prompt card
- progress summary card

---

## 5. Flutter implementation plan

### Theme system
Create a centralized theme with:
- color palette
- text styles
- spacing constants
- border radius values
- motion settings

### Reusable widgets
Build shared widgets for:
- cards
- buttons
- progress displays
- reward feedback
- character guide UI

### Design tokens
Use a token-based structure for:
- primaryColor
- accentColor
- successColor
- surfaceColor
- textPrimaryColor
- textSecondaryColor

### Suggested Flutter structure
- lib/core/design/theme.dart
- lib/core/design/design_tokens.dart
- lib/features/learn/presentation/widgets/
- lib/features/learn/presentation/screens/

---

## 6. Usability testing plan

### Test with
- children
- parents
- different devices and screen sizes

### Measure
- ease of use
- learning completion
- engagement
- confidence during first use

### Key usability moments
- first app opening
- first lesson
- first reward
- first game
- first completed module

### Success criteria
- children can start a lesson without confusion
- reward feedback feels motivating
- navigation feels obvious and calm
- the experience supports learning rather than distraction
