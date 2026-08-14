# Nepali Bhasha AI Design System

## Overview

The design system is the single source of truth for visual language across the app. It standardizes typography, colors, spacing, radius, elevation, motion, buttons, cards, and child-friendly UI patterns without changing the app’s core behavior.

## Tokens

### Typography
- Display: 34px, bold, tight letter spacing
- Heading: 28px, bold
- Title: 20px, semibold
- Subtitle: 16px, semibold
- Body: 14px, regular
- Caption: 12px, medium

### Colors
- Primary: purple for core actions
- Secondary: teal for supporting actions
- Surface: soft background
- Success, Warning, Error, Reward, Lesson, Quiz, Speaking, Progress: semantic palette for status and content areas

### Spacing
- XS: 4px
- S: 8px
- M: 12px
- L: 16px
- XL: 24px
- XXL: 32px

### Radius
- Buttons: 16px
- Cards: 20px
- Dialogs: 24px
- Images: 16px

### Elevation
- None: 0
- Small: 2
- Medium: 4
- Large: 8

## Components

### Buttons
- AppPrimaryButton
- AppSecondaryButton
- AppOutlineButton
- AppIconButton
- AppChildFriendlyButton

### Cards
- AppCard
- AppLessonCard
- AppRewardCard
- AppMissionCard

### Icons
- AppIcons provides a consistent mapping for lesson, reward, mission, progress, speaking, quiz, and parent scenarios.

## Usage

```dart
AppPrimaryButton(
  label: 'Start learning',
  onPressed: () {},
)
```

```dart
AppCard(
  title: 'Today’s mission',
  subtitle: 'Practice three times and celebrate',
)
```

## Migration plan

1. Keep existing features intact and swap hardcoded colors, spacing, and card styles to system components gradually.
2. Introduce system components in high-traffic screens first such as home, lesson flow, and progress views.
3. Replace repeated inline styles with themed typography and spacing tokens.
4. Add new features through the system so every screen stays consistent.
