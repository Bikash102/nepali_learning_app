# Enterprise Database Architecture & Data Platform Specification
Version 1.0

## 1. Database Philosophy

### Data Ownership
Data ownership will be assigned clearly by domain:
- identity data owned by identity services
- learning progress owned by learning services
- content owned by CMS services
- speech and audio metadata owned by media and speech services
- analytics owned by analytics services
- AI interaction data owned by AI services

### Source of Truth
The system will maintain clear authoritative sources:
- transactional database for operational data
- content database for educational content and media metadata
- analytics warehouse for reporting and analysis
- cache layer for performance and transient state

### Consistency Model
The system will use:
- strong consistency for critical user identity and progress state where appropriate
- eventual consistency for analytics and some recommendation pipelines
- optimistic concurrency for offline sync and content updates

### Offline-first Principles
The platform must support:
- local storage of lessons and progress
- local queueing of changes
- delayed sync when network is unavailable
- conflict detection and resolution

### Synchronization Philosophy
Synchronization should be:
- incremental
- idempotent
- resumable
- conflict-aware
- observable

### Scalability Goals
The database platform must scale from:
- small family and classroom usage
- school deployments
- national and global growth

### Data Lifecycle
Each data type will have a lifecycle policy:
- active data
- archived data
- deleted data
- retention rules
- privacy-compliant disposal

---

## 2. High-Level Data Model

The platform will be organized into the following major domains:

### Identity Domain
- users
- profiles
- roles
- permissions
- organizations
- devices
- sessions
- authentication providers
- parent-child relationships
- teacher-class relationships

### Learning Domain
- curriculum
- course
- module
- unit
- lesson
- activity
- exercise
- assessment
- competency
- learning objective
- prerequisite
- mastery record

### Language Domain
- letter
- matra
- word
- sentence
- paragraph
- story
- conversation
- vocabulary group
- grammar rule
- pronunciation pattern

### Speech Domain
- audio asset
- voice model
- pronunciation attempt
- recognition result
- feedback
- confidence score
- speaker profile

### AI Domain
- tutor session
- conversation turn
- recommendation
- learning context
- prompt template
- grounding source
- safety review
- evaluation result

### Gamification Domain
- badge
- achievement
- reward
- mission
- daily goal
- streak
- avatar
- inventory
- coins
- leaderboard optional

### Culture Domain
- festival
- location
- province
- heritage site
- food
- song
- instrument
- traditional dress
- historical figure
- story collection

### CMS Domain
- draft
- published content
- version
- translation
- review
- approval
- workflow
- media library

### Media Domain
- images
- illustrations
- audio
- video
- animation
- metadata
- licenses
- copyright

### Analytics Domain
- learning events
- navigation events
- session events
- performance metrics
- retention metrics
- feature usage
- crash reports
- AI usage

### Administration Domain
- admin actions
- audit trails
- system configuration

---

## 3. Identity Domain

### Core Entities

#### User
Attributes:
- id
- external_id
- email
- phone
- display_name
- locale
- created_at
- updated_at
- status

#### Profile
Attributes:
- id
- user_id
- age_group
- language_level
- avatar_id
- preferences
- accessibility_settings
- created_at

#### Role
Attributes:
- id
- name
- description

#### Permission
Attributes:
- id
- name
- resource
- action

#### Organization
Attributes:
- id
- name
- type
- country
- locale
- created_at

#### Device
Attributes:
- id
- user_id
- device_type
- device_id
- app_version
- last_seen_at

#### Session
Attributes:
- id
- user_id
- token_id
- issued_at
- expires_at
- revoked_at

#### Authentication Provider
Attributes:
- id
- user_id
- provider_name
- provider_user_id
- created_at

#### Parent-Child Relationship
Attributes:
- id
- parent_user_id
- child_user_id
- relationship_type
- created_at

#### Teacher-Class Relationship
Attributes:
- id
- teacher_user_id
- class_id
- role
- created_at

### Relationships
- one user has one profile
- one user can have many devices
- one user can have many sessions
- many users can belong to one organization
- many parents can link to many children
- many teachers can belong to many classes

---

## 4. Academic Domain

### Core Entities

#### Curriculum
Attributes:
- id
- name
- version
- locale
- status
- created_at

#### Course
Attributes:
- id
- curriculum_id
- title
- description
- level
- order_index

#### Module
Attributes:
- id
- course_id
- title
- description
- order_index

#### Unit
Attributes:
- id
- module_id
- title
- order_index

#### Lesson
Attributes:
- id
- unit_id
- lesson_key
- title
- objective
- difficulty_level
- estimated_duration
- status
- created_at

#### Activity
Attributes:
- id
- lesson_id
- type
- order_index
- content_ref

#### Exercise
Attributes:
- id
- activity_id
- type
- prompt
- answer_key
- difficulty

#### Assessment
Attributes:
- id
- lesson_id
- assessment_type
- passing_score
- max_score

#### Competency
Attributes:
- id
- code
- domain
- description
- mastery_level

#### Learning Objective
Attributes:
- id
- lesson_id
- competency_id
- description
- order_index

#### Prerequisite
Attributes:
- id
- lesson_id
- prerequisite_lesson_id
- relation_type

#### Mastery Record
Attributes:
- id
- user_id
- lesson_id
- competency_id
- mastery_score
- status
- last_attempted_at

### Relationships
- one curriculum has many courses
- one course has many modules
- one module has many units
- one unit has many lessons
- one lesson has many activities and assessments
- many competencies can be linked to many lessons

---

## 5. Language Domain

### Core Entities

#### Letter
Attributes:
- id
- unicode_value
- transliteration
- sound_key
- category
- order_index

#### Matra
Attributes:
- id
- letter_id
- matra_symbol
- pronunciation_pattern
- description

#### Word
Attributes:
- id
- lemma
- transliteration
- meaning
- part_of_speech
- difficulty_level
- locale

#### Sentence
Attributes:
- id
- text
- translation
- difficulty_level
- lesson_id

#### Paragraph
Attributes:
- id
- text
- lesson_id
- order_index

#### Story
Attributes:
- id
- title
- body_text
- locale
- age_group
- difficulty_level

#### Conversation
Attributes:
- id
- topic
- prompt
- expected_response
- lesson_id

#### Vocabulary Group
Attributes:
- id
- name
- description
- locale

#### Grammar Rule
Attributes:
- id
- title
- rule_text
- example
- locale

#### Pronunciation Pattern
Attributes:
- id
- target_text
- phonetic_pattern
- difficulty_level
- description

### Relationships
- one letter can have many matras
- many words can belong to many vocabulary groups
- many stories can reference many vocabulary items and lessons

---

## 6. Speech Domain

### Core Entities

#### Audio Asset
Attributes:
- id
- content_type
- content_id
- file_path
- storage_uri
- duration_seconds
- quality_score
- locale
- voice_type
- created_at

#### Voice Model
Attributes:
- id
- name
- provider
- locale
- quality_score
- is_default

#### Pronunciation Attempt
Attributes:
- id
- user_id
- lesson_id
- target_text
- audio_ref
- created_at
- score

#### Recognition Result
Attributes:
- id
- pronunciation_attempt_id
- transcript
- confidence_score
- recognized_tokens
- error_flags

#### Feedback
Attributes:
- id
- pronunciation_attempt_id
- message
- feedback_type
- created_at

#### Confidence Score
Attributes:
- id
- attempt_id
- accuracy_score
- clarity_score
- completeness_score

#### Speaker Profile
Attributes:
- id
- user_id
- voice_signature
- accent_profile
- locale

### Relationships
- one pronunciation attempt has one or more recognition results
- one user can have many pronunciation attempts
- one audio asset can be used across many lessons and content items

---

## 7. AI Domain

### Core Entities

#### Tutor Session
Attributes:
- id
- user_id
- started_at
- ended_at
- mode
- status

#### Conversation Turn
Attributes:
- id
- tutor_session_id
- role
- content
- created_at
- model_version

#### Recommendation
Attributes:
- id
- user_id
- lesson_id
- reason
- score
- created_at

#### Learning Context
Attributes:
- id
- user_id
- current_level
- weak_competencies
- completed_objectives
- preferences
- updated_at

#### Prompt Template
Attributes:
- id
- name
- version
- prompt_text
- category
- status

#### Grounding Source
Attributes:
- id
- source_type
- source_id
- relevance_score
- created_at

#### Safety Review
Attributes:
- id
- session_id
- review_status
- flags
- reviewed_at

#### Evaluation Result
Attributes:
- id
- model_version
- eval_type
- score
- notes
- created_at

### Relationships
- one tutor session has many conversation turns
- one user has many recommendations and learning contexts
- one prompt template can be linked to many sessions

---

## 8. Gamification Domain

### Core Entities

#### Badge
Attributes:
- id
- name
- description
- icon_url
- tier

#### Achievement
Attributes:
- id
- user_id
- badge_id
- earned_at

#### Reward
Attributes:
- id
- user_id
- type
- value
- earned_at

#### Mission
Attributes:
- id
- title
- description
- target_value
- reward_id

#### Daily Goal
Attributes:
- id
- user_id
- target_type
- target_value
- achieved_at

#### Streak
Attributes:
- id
- user_id
- streak_count
- last_activity_date

#### Avatar
Attributes:
- id
- user_id
- avatar_style
- unlocked_at

#### Inventory
Attributes:
- id
- user_id
- item_type
- quantity

#### Coins
Attributes:
- id
- user_id
- balance
- updated_at

#### Leaderboard (optional)
Attributes:
- id
- user_id
- score
- period

### Relationships
- one badge can be earned by many users
- one user can have many achievements and rewards

---

## 9. Culture Domain

### Core Entities

#### Festival
Attributes:
- id
- name
- date_description
- description
- region

#### Location
Attributes:
- id
- name
- province_id
- latitude
- longitude

#### Province
Attributes:
- id
- name
- region

#### Heritage Site
Attributes:
- id
- name
- description
- location_id

#### Food
Attributes:
- id
- name
- description
- region

#### Song
Attributes:
- id
- title
- description
- region

#### Instrument
Attributes:
- id
- name
- description

#### Traditional Dress
Attributes:
- id
- name
- region

#### Historical Figure
Attributes:
- id
- name
- description

#### Story Collection
Attributes:
- id
- title
- description
- theme

### Relationships
- many locations belong to one province
- many heritage sites belong to one location
- many cultural items can be linked to stories and lessons

---

## 10. CMS Domain

### Core Entities

#### Draft
Attributes:
- id
- content_type
- content_id
- author_id
- body_json
- created_at

#### Published Content
Attributes:
- id
- content_type
- content_id
- version_id
- published_at

#### Version
Attributes:
- id
- content_type
- content_id
- version_number
- snapshot
- created_at

#### Translation
Attributes:
- id
- content_id
- locale
- translated_text
- status

#### Review
Attributes:
- id
- content_id
- reviewer_id
- status
- comments

#### Approval
Attributes:
- id
- content_id
- approved_by
- approved_at

#### Workflow
Attributes:
- id
- name
- current_stage
- content_id

#### Media Library
Attributes:
- id
- media_id
- content_id
- usage_type

### Relationships
- one content item can have many versions
- one content item can have many translations
- one review can target one content item

---

## 11. Media Domain

### Store Types
- images
- illustrations
- audio
- video
- animation

### Core Attributes
- id
- media_type
- file_uri
- checksum
- width
- height
- duration_seconds
- locale
- license_id
- copyright_note
- created_at

### Metadata
- alt_text
- caption
- tags
- language
- usage_context

### Licenses and Copyright
- license_type
- owner_name
- attribution_required
- expiry_date

---

## 12. Analytics Domain

### Event Categories
- learning events
- navigation events
- session events
- performance events
- retention events
- feature usage events
- crash reports
- AI usage events

### Core Attributes
- id
- event_name
- user_id
- session_id
- timestamp
- event_properties
- device_type
- app_version

### Reporting Considerations
- event-level data for detailed analysis
- aggregated tables for dashboards
- retention and cohort calculations
- performance monitoring and error insights

---

## 13. Relationship Design

### One-to-One
Examples:
- user to profile
- device to current session

### One-to-Many
Examples:
- curriculum to lessons
- lesson to activities
- user to achievements

### Many-to-Many
Examples:
- users to roles
- lessons to competencies
- vocabulary groups to words
- stories to cultural concepts

### Hierarchical
Examples:
- curriculum → course → module → unit → lesson
- organization → class → student

### Polymorphic
Use carefully for content references, events, and media attachments.

### Event Relationships
Event records may reference:
- user
- lesson
- session
- device
- content item

---

## 14. Indexing Strategy

### Lesson Loading
Indexes on:
- lesson_id
- unit_id
- difficulty_level
- status
- locale

### Word Search
Indexes on:
- lemma
- transliteration
- locale
- difficulty_level

### AI Retrieval
Indexes on:
- user_id
- session_id
- created_at
- model_version

### Offline Sync
Indexes on:
- user_id
- device_id
- last_synced_at
- operation_type
- record_id

### Analytics
Indexes on:
- timestamp
- user_id
- event_name
- session_id

### Reporting
Materialized views or aggregated tables for:
- daily active users
- lesson completion trends
- pronunciation progress
- retention metrics

---

## 15. Offline Synchronization

### Principles
The database architecture must support:
- local persistence on device
- offline editing and scoring
- sync queue for pending mutations
- conflict detection and resolution

### Sync Components
- local SQLite or equivalent embedded store
- sync ledger table
- remote transaction log
- device identity and last sync metadata

### Conflict Resolution
Recommended strategy:
- last-write-wins for simple progress records
- merge strategy for richer objects
- version vectors for multi-device consistency

### Incremental Sync
Only changed records should be synchronized after the initial download.

### Deleted Records
Use tombstone markers and soft-delete columns for safety.

### Retry Strategy
- exponential backoff
- retry queue with deduplication
- sync status tracking

---

## 16. Security

### Encryption
- TLS for data in transit
- encrypted storage for sensitive data
- field-level encryption for child data where appropriate

### Access Control
- role-based access control
- relationship-based access for parent/teacher/school data

### Field-Level Protection
Protect sensitive fields such as:
- phone numbers
- personally identifiable information
- child profile details
- medical or special education flags if introduced later

### Audit Logs
Maintain immutable audit trails for:
- admin actions
- content changes
- role changes
- privacy requests
- data deletion

### Data Retention
Set retention policies by domain:
- analytics data may be retained longer than active learning state
- child and account data retained according to policy and legal requirements

### Privacy Controls
Support:
- consent management
- deletion request handling
- export request support
- parental access controls

---

## 17. Multi-Language Support

The schema should support:
- Nepali
- English
- Hindi
- Spanish
- future languages

### Design Approach
Use:
- locale column on translatable content
- translation tables for localizable text
- common content IDs for shared concepts
- separate display fields per language where needed

This avoids schema redesign when new languages are added.

---

## 18. Data Warehouse

### Reporting Database
A separate warehouse or analytics store should be used for:
- educational analytics
- school analytics
- AI analytics
- business intelligence

### Warehouse Components
- fact tables for events and assessments
- dimension tables for users, lessons, dates, devices, locales
- aggregated summary tables for reporting

### Analytical Use Cases
- DAU/WAU and retention
- lesson completion trends
- pronunciation improvement metrics
- content performance analysis
- school adoption and usage reporting

---

## 19. Backup & Disaster Recovery

### Backup Schedule
- daily full backup
- incremental backups throughout the day
- point-in-time recovery where supported

### Restore Testing
- monthly or quarterly restore drills

### Geo-Redundancy
- replicate critical data across regions for resilience

### Recovery Objectives
- Recovery Time Objective (RTO): define target for restoration
- Recovery Point Objective (RPO): define acceptable data loss window

---

## 20. Database Roadmap

### Phase 1: Core Education
- user and profile tables
- learning content tables
- progress and competency tables
- local offline store

### Phase 2: Speech
- audio and speech tables
- pronunciation attempt and feedback tables
- recognition result tables

### Phase 3: AI
- tutor sessions
- conversation turns
- recommendations
- evaluation results
- grounding sources

### Phase 4: Schools
- classes, teachers, school organizations, assignments, reports

### Phase 5: Global Ecosystem
- multi-language support
- regional deployment
- analytics warehouse expansion
- advanced data products

---

# Enterprise ERD Summary

## Core Entity Groups
1. Identity
2. Academic
3. Language
4. Speech
5. AI
6. Gamification
7. Culture
8. CMS
9. Media
10. Analytics
11. Administration

## Relationship Model Highlights
- hierarchical curriculum structure
- user-centric progress and mastery records
- content-to-lesson linking
- speech and AI data linked to learning context
- offline sync queues for device-based operation
- analytics event fact tables for reporting

---

# Domain-Driven Data Model Summary

This data model is designed to support:
- child learning and progress tracking
- AI tutoring and recommendation
- speech practice and pronunciation intelligence
- content publishing and media management
- school and parent engagement
- privacy and audit compliance
- future global scale

---

# Table Specification Summary

## Core Operational Tables
- users
- profiles
- roles
- permissions
- organizations
- devices
- sessions
- lessons
- activities
- assessments
- competencies
- mastery_records
- words
- stories
- audio_assets
- pronunciation_attempts
- tutor_sessions
- recommendations
- achievements
- content_versions
- media_assets
- analytics_events

## Supporting Tables
- sync_queue
- tombstones
- audit_log
- review_workflows
- translations
- notification_records
- subscriptions

---

# Offline Sync Architecture Summary

## Client-Side Store
- local SQLite or embedded store
- cached lessons and content
- pending mutations queue

## Sync Workflow
1. app writes local changes
2. changes are queued
3. sync service retries when online
4. remote store applies changes
5. server acknowledges and clears queue

## Conflict Strategy
- last-write-wins for simple updates
- merge rules for compound objects
- version vector support for complex data

---

# Analytics Schema Summary

## Fact Tables
- learning_events_fact
- session_fact
- retention_fact
- feature_usage_fact
- ai_usage_fact

## Dimension Tables
- user_dim
- lesson_dim
- device_dim
- date_dim
- locale_dim
- organization_dim

---

# AI Data Architecture Summary

## AI Data Inputs
- learner profile
- learning context
- lesson metadata
- speech results
- progress and mastery data

## AI Data Outputs
- recommendations
- tutor responses
- feedback
- evaluations
- prompt metadata

## Safety and Governance
- safety review logs
- prompt versioning
- grounding source tracking

---

# Security Model Summary

## Protective Measures
- encrypted storage and transport
- RBAC and ABAC access control
- field-level protections
- immutable audit logs
- privacy and deletion workflows

---

# Five-Year Database Evolution Roadmap

## Year 1
- core education and progress model
- local sync and content store
- analytics event collection

## Year 2
- speech and pronunciation analytics
- AI session history and recommendations
- CMS workflow and review model

## Year 3
- school and organization data model growth
- enhanced warehouse and BI reporting
- multi-language expansion support

## Year 4
- advanced data products and personalization datasets
- richer AI evaluation and safety datasets

## Year 5
- global multi-region deployment
- cross-border data governance support
- advanced analytics and ecosystem integrations
