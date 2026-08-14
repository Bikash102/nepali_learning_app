# Admin CMS Architecture Diagram

## Overview
The Admin CMS is the internal content operations layer for Nepali Bhasha AI. It enables content creators, reviewers, and analysts to build and manage educational content without requiring app code changes.

## System flow

Admin CMS
  |
  +-------------------------------+
  |                               |
  | Content Creator Team          |
  | Review Team                   |
  | Analytics Team                |
  |                               |
  +-------------------------------+
                |
                v
         Content API / Backend
                |
                v
       Flutter Mobile App

## Main modules

### Content Creator Team
Responsible for:
- creating lessons
- creating vocabulary and activities
- uploading media assets
- drafting stories and cultural modules

### Review Team
Responsible for:
- validating educational accuracy
- checking Nepali language quality
- reviewing cultural content for sensitivity
- approving content for publishing

### Analytics Team
Responsible for:
- reviewing lesson performance
- measuring engagement and retention
- identifying content improvement opportunities
- informing future content strategy

## Content API layer
The Content API acts as the bridge between the CMS and the mobile app.

It should provide:
- lesson content
- vocabulary content
- audio and image assets
- quizzes and activities
- cultural modules
- publishing status and versioning data

## Mobile app integration
The Flutter app consumes the content through the API layer.

This allows:
- content updates without changing app code
- faster publishing cycles
- safer content rollouts
- support for future offline and personalized learning experiences

## Recommended architecture principle
Separate content creation and review from the app runtime. This makes the platform easier to manage, scale, and evolve over time.
