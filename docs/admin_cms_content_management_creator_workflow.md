# Admin CMS, Content Management & Educational Creator Workflow

## 1. Vision
Create a powerful internal platform where educators, language experts, and creators can build, review, manage, and publish Nepali learning content without changing app code.

## 2. Core purpose
The CMS should make it easy to:
- create and edit lessons
- manage vocabulary and activities
- attach audio and images
- review content for quality and accuracy
- publish updates safely
- support future multi-language and multi-market growth

## 3. Primary users
### Administrators
- manage content publishing
- approve new material
- control access and permissions

### Educators
- create lesson plans and learning paths
- review content quality
- adjust difficulty and sequencing

### Language experts
- validate Nepali language accuracy
- review pronunciation and grammar
- ensure cultural sensitivity

### Content creators
- produce stories, images, quizzes, and activities
- upload media and assets
- organize content into lessons and modules

## 4. Core CMS capabilities

### Content authoring
- create lessons
- create vocabulary items
- create quizzes and activities
- create stories and cultural modules
- create audio and image references

### Content review
- draft and review states
- approval workflows
- comments and revisions
- version history

### Publishing
- publish to staging or production
- schedule content releases
- rollback to earlier versions
- manage content visibility

### Media management
- upload and organize images
- upload and organize audio
- tag assets by lesson, topic, or age group
- track licensing and ownership

### User and permission management
- roles for admin, editor, reviewer, creator, and viewer
- content access control
- audit logs for changes

## 5. Recommended content modules

### Lessons module
Create and manage:
- lesson title
- learning objective
- target age group
- sequence number
- prerequisite lessons
- activities
- rewards
- published status

### Vocabulary module
Create and manage:
- Nepali word
- Romanization
- English meaning
- image asset
- audio asset
- example sentence
- difficulty level
- related lesson

### Activity module
Create and manage:
- quiz content
- matching activity
- trace activity
- memory card activity
- puzzle activity

### Culture module
Create and manage:
- festivals
- stories
- heritage content
- geography and local context
- cultural explanation and accuracy notes

### Audio and media module
Manage:
- voice assets
- narration files
- image files
- licensing metadata
- source attribution

## 6. Creator workflow

### Step 1: Draft content
A creator creates a new lesson, word, story, or activity in draft mode.

### Step 2: Attach assets
The creator adds:
- audio
- images
- related vocabulary
- example sentences

### Step 3: Review content
A reviewer checks:
- educational correctness
- Nepali language accuracy
- cultural sensitivity
- age appropriateness
- technical readiness

### Step 4: Approve and publish
Once approved, the content can be published to:
- staging environment
- internal beta
- production release

### Step 5: Track performance
Published content should be monitored for:
- lesson completion
- engagement
- quiz performance
- retention and feedback

## 7. Workflow roles

### Creator
- drafts learning content
- uploads media
- submits for review

### Reviewer
- checks quality and correctness
- requests edits
- approves content

### Editor
- organizes content into lessons and learning paths
- manages scheduling and publishing

### Admin
- approves releases
- manages permissions
- controls publishing and rollback

## 8. Publishing model
The CMS should support:
- draft
- under review
- approved
- published
- archived

This enables safe content management and controlled rollout.

## 9. Content governance rules
The CMS should enforce:
- human review before publication
- language expert review for Nepali accuracy
- cultural review for sensitivity and authenticity
- licensing checks before media publish
- versioning for all content changes

## 10. Technical architecture recommendation
The CMS should be decoupled from the app experience.

### Recommended approach
- use a web-based admin backend
- store content in a structured database
- expose content through an API or content package
- let the Flutter app consume curated content dynamically

### Benefits
- no app code changes for content updates
- faster publishing cycle
- better collaboration between creators and reviewers
- easier scaling for large content libraries

## 11. Recommended content fields
Every content item should include:
- id
- title
- description
- status
- owner
- review status
- created date
- updated date
- related assets
- target audience
- difficulty level
- publishing version

## 12. Future expansion
The system should eventually support:
- multi-language content creation
- school portal integration
- classroom assignment workflows
- parent-facing content suggestions
- AI-assisted content generation with human review

## 13. Success criteria
The CMS will be successful when:
- content creators can publish without engineering support
- reviewers can approve content quickly and safely
- new lessons and vocabulary can be added efficiently
- content quality stays high as the library grows
