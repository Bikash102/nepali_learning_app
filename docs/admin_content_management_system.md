# Admin Dashboard & Content Management System v1

## Purpose
This document defines a secure, scalable admin system for Nepali Bhasha AI that allows authorized users to create, review, update, and publish educational content without requiring developers to change app code for every new lesson.

---

## 1. Admin Architecture

### Recommended architecture
The admin system should be built as a separate, secure content-management layer that connects to the same content repositories and storage used by the mobile app.

### Suggested stack
- Flutter Web Admin for a consistent product experience with the existing Flutter ecosystem
- Firebase Auth for authentication
- Firestore for content storage and review state
- Cloud Storage for audio and image files
- Cloud Functions or a lightweight API layer for validation, moderation, and publishing rules

### Why this fits the project
- Keeps the admin experience aligned with the existing Flutter-based product.
- Allows content to be managed centrally without changing the learner-facing app code.
- Supports future migration to a dedicated backend if content operations grow.

### Admin architecture layers
1. Authentication and access control
2. Dashboard and content operations UI
3. Content service layer
4. Storage layer for media
5. Review and publishing workflow
6. Audit and logging layer

---

## 2. Database Design

### Core collections
```text
admins/{adminId}
roles/{roleId}
content/courses/{courseId}
content/levels/{levelId}
content/units/{unitId}
content/lessons/{lessonId}
content/activities/{activityId}
content/letters/{letterId}
content/matras/{matraId}
content/words/{wordId}
content/sentences/{sentenceId}
content/stories/{storyId}
content/cultures/{cultureId}
content/quizzes/{quizId}
content/reviews/{reviewId}
content/versions/{contentId}
media/{fileId}
auditLogs/{logId}
```

### Content document shape
Each content document should include:
- id
- type
- locale
- title
- status
- version
- reviewStatus
- createdAt
- updatedAt
- authorId
- reviewerId
- publishedAt
- tags
- difficulty
- ageGroup

### Versioning strategy
Every update should create a new version record and preserve the prior version for rollback.

### Storage strategy
- Structured metadata in Firestore
- Media files in Cloud Storage
- Public or signed URLs for app consumption

---

## 3. User Roles and Permissions

### Super Admin
Can:
- manage all users and roles
- create, edit, publish, and delete content
- manage review workflows
- view analytics
- access audit logs

### Content Manager
Can:
- create and edit lessons, words, stories, culture content, and quizzes
- upload media
- submit content for review
- schedule updates

### Language Reviewer
Can:
- review text, grammar, and spelling
- approve or reject content changes
- request revisions

### Audio Reviewer
Can:
- review audio files and narration quality
- approve or reject media assets

### Teacher
Can:
- view published content and curriculum structure
- review lesson plans or assigned content
- view limited analytics

### Analytics Viewer
Can:
- view dashboards and usage summaries
- view completion rates and review status
- not edit content

### Permission model
Use role-based access control with document-level restrictions where necessary.

---

## 4. Content Workflow

### Lifecycle
Draft
↓
Review
↓
Approve
↓
Publish

### Workflow states
- Draft: content is being prepared
- Review: content is awaiting human review
- Approved: content is accepted and ready for publication
- Published: content is visible to the learner app
- Archived: old version removed from active use

### Review tracking
Each content item should track:
- reviewer identity
- review date
- review decision
- comments
- change summary

### Publishing rule
Only published content should be delivered to the mobile app.
Draft and in-review content remain hidden.

---

## 5. Admin UI Screens

### Dashboard
Show:
- total lessons
- total words
- total users
- completion rate
- pending reviews
- recent content updates

### Content list screen
Show:
- content title
- type
- status
- last updated date
- assigned reviewer
- version number

### Lesson editor
Allow:
- create lesson
- edit lesson
- add learning objectives
- add activities
- assign difficulty
- add media references
- schedule publication

### Letter management screen
Manage:
- स्वर
- व्यञ्जन
- मात्रा
- character
- romanization
- audio
- stroke guide
- examples

### Vocabulary management screen
Manage:
- words
- categories
- images
- audio
- examples
- difficulty

### Story management screen
Manage:
- stories
- illustrations
- audio narration
- questions
- vocabulary links

### Culture management screen
Manage:
- places
- festivals
- heritage
- food
- traditions
- description
- images
- location
- language versions

### Media management screen
Support:
- audio upload
- image upload
- file validation
- compression
- metadata editing

### Review screen
Support:
- view pending items
- compare versions
- approve or reject
- add reviewer comments

### Version history screen
Show:
- all prior versions
- change summary
- rollback option

---

## 6. Content Management Capabilities

### Create lesson
Content managers should be able to:
- create a new lesson
- add title, objective, difficulty, estimated time
- assign activities and learning items
- save as draft

### Edit lesson
Allow updates to:
- lesson text
- example words
- media references
- quiz links
- prerequisites

### Delete lesson
Delete should be soft-delete by default so history remains available.

### Publish lesson
Publishing should move content from approved to published state and make it visible to the app.

### Schedule update
Content can be scheduled for future publication so campaigns and curriculum changes can be planned in advance.

---

## 7. Version Control and Rollback

Every content update should:
- create a new version entry
- preserve the previous version
- allow rollback to an earlier version
- store change metadata such as reason, author, and timestamp

### Rollback rule
Rollback should restore the previous published version and update review state accordingly.

---

## 8. AI Assistance

### Future support
The admin system should eventually support:
- generating quiz questions
- suggesting examples
- checking spelling
- translating drafts

### Governance
All AI-generated suggestions must be:
- reviewed by a human
- clearly labeled as draft assistance
- approved before publication

---

## 9. Security Plan

### Authentication
- Use Firebase Auth or a secure identity provider.
- Require MFA for privileged roles where practical.

### Role permissions
- Enforce permissions server-side.
- Do not rely only on UI visibility.

### Audit logs
Track:
- who created or edited content
- when it changed
- what changed
- who approved or published it

### Secure APIs
- Use authenticated endpoints
- Validate file types and sizes
- Restrict content operations by role
- Reject unauthorized updates

### Data protection
- Protect learner and teacher data
- Keep admin access limited to authorized users
- Avoid exposing draft and unpublished content to the learner app

---

## 10. Flutter Integration Plan

### Preferred approach
Use Flutter Web Admin as the initial admin experience because it fits the existing Flutter codebase and keeps the product consistent.

### API layer
Create a stable API layer that exposes:
- list content
- get content by id
- create/update content
- submit for review
- approve or reject content
- publish content
- rollback version

### Mobile app connection
The mobile app should consume only published content through the same repository abstraction used today.

### Migration rule
Drafts stay in the admin layer and content repository; published content is the only content surfaced to learners.

---

## 11. Development Roadmap

### Phase 1
- Build authentication and role management
- Create dashboard and content list screens
- Add lesson and vocabulary management
- Add review workflow basics

### Phase 2
- Add media upload and file validation
- Implement version history and rollback
- Add audit logs

### Phase 3
- Add story, culture, and quiz management
- Add scheduling and publishing controls
- Prepare AI-assisted drafting tools

### Phase 4
- Expand analytics and reporting
- Add multi-language publishing and review support
- Improve scale and operational reliability

---

## 12. Security and Operations Summary
The admin system must be designed as a secure content operations layer, not just a set of screens. It needs role-based access, review workflow, strict publishing controls, media management, and auditability so the project can grow without sacrificing quality or safety.
