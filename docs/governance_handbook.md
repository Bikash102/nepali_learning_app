# Nepali Bhasha AI Governance Handbook

## Purpose
This handbook is the single decision-making reference for the Nepali Bhasha AI project. It defines how the product will be designed, built, reviewed, tested, released, and maintained over the next 10+ years.

## Scope
This handbook applies to product, engineering, curriculum, design, content, QA, AI, and release decisions. Any proposal that conflicts with this document must be revised or escalated.

---

## 1. Mission & Values

### Mission
To help children and learners build strong Nepali language skills through joyful, culturally authentic, safe, and effective digital learning experiences.

### Vision
To become a trusted, long-term platform for Nepali learning that serves families, schools, teachers, and learners across generations and geographies.

### Educational philosophy
Learning should be progressive, engaging, and rooted in real communication. The product should move from sound to letter to word to sentence to story to conversation.

### Child-first principles
- Every experience should be age-appropriate and understandable.
- Learning should feel encouraging, not stressful.
- Short, focused sessions are preferred over long, overwhelming ones.
- Children should be able to learn with minimal adult assistance.

### Cultural authenticity
Nepali identity, language, traditions, and cultural context must be treated as core product assets, not decorative features.

### Technical excellence
The platform must be reliable, maintainable, accessible, scalable, and easy to evolve as the product matures.

---

## 2. Non-Negotiable Principles
Every feature must satisfy all of the following:

- Educational value: the feature must improve learning outcomes or learner engagement.
- Child safety: the experience must be safe, age-appropriate, and privacy-conscious.
- Accessibility: the experience must be usable by learners with different needs and abilities.
- Performance: the experience must remain fast and responsive on target devices.
- Maintainability: the implementation must be understandable and easy to evolve.
- Scalability: the solution must work as content, users, and feature scope grow.
- No unnecessary complexity: prefer simple, proven approaches over clever but fragile ones.

If a feature fails any of these, it should not be approved.

---

## 3. Decision Framework
Before approving any feature, the team must answer the following questions:

1. Does it improve learning?
2. Is it age appropriate?
3. Can it scale?
4. Can it be tested?
5. Does it preserve Nepali culture accurately?
6. Does it respect child privacy and safety?
7. Does it fit the existing architecture without introducing unnecessary complexity?

Approval requires clear evidence for each answer.

---

## 4. Engineering Standards

### Folder structure
Use a feature-based structure aligned to the current Flutter architecture:

- lib/features/[feature]/domain
- lib/features/[feature]/application
- lib/features/[feature]/data
- lib/features/[feature]/presentation
- lib/shared
- test/unit
- test/widget
- test/integration
- assets/images
- assets/audio
- assets/content

### Naming conventions
- Files: snake_case
- Classes: PascalCase
- Functions and variables: camelCase
- Constants: lowerCamelCase or UPPER_SNAKE_CASE where appropriate
- Feature IDs and content IDs: stable, descriptive, lowercase strings

### Architecture rules
- Keep UI and business logic separate.
- Prefer repository and service abstractions over hardcoded logic.
- Make content data-driven whenever possible.
- Avoid mixing educational logic with presentation code.
- Favor small, composable widgets and services.
- Keep new dependencies justified and documented.

### Code review checklist
Each review must confirm:
- the change matches the product goal
- the implementation is understandable
- tests exist or are updated
- accessibility and performance concerns were reviewed
- the change does not increase technical debt unnecessarily
- documentation is updated where needed

### Documentation requirements
Every significant feature must include:
- a short description of purpose
- architecture notes where relevant
- content assumptions or dependencies
- testing notes
- any known limitations

### Testing requirements
- Unit tests for logic and domain rules
- Widget tests for UI interactions
- Integration tests for multi-step user flows
- Content validation tests for lesson and metadata structure
- Manual testing on real devices before release

---

## 5. Content Standards
Every lesson must include:

- Learning objective
- Examples
- Audio
- Images
- Practice
- Assessment
- Difficulty
- Estimated completion time

### Content quality rules
- Use correct Nepali spelling and grammar.
- Ensure pronunciation and Romanization are accurate.
- Keep content age-appropriate and pedagogically sound.
- Use culturally authentic examples and contexts.
- Prefer progressive learning paths over isolated topics.

### Content structure
Every lesson should define:
- target skill
- estimated duration
- prerequisites
- learning outcome
- assessment type
- related vocabulary and grammar

---

## 6. Design Standards

### Typography
- Use clear, legible type suitable for children and parents.
- Respect hierarchy and readability over decorative styling.
- Favor larger sizes for primary instructions and labels.

### Spacing
- Use consistent spacing scales for layout clarity.
- Ensure content has enough breathing room for touch-based interaction.

### Animation
- Animation should support learning, not distract from it.
- Use light, purposeful transitions and feedback.
- Avoid excessive motion or autoplay effects.

### Icons
- Use simple, consistent, recognizable icons.
- Ensure icons are understandable without requiring prior explanation.

### Illustrations
- Use inclusive, child-friendly, culturally grounded visuals.
- Avoid stereotyped or misleading depictions.

### Accessibility
- Meet WCAG-aligned expectations where practical.
- Ensure keyboard and screen-reader support for interactive elements.
- Provide audio alternatives and readable labels.

### Responsive layouts
- Support phone and tablet layouts.
- Ensure touch targets remain comfortable and clear.
- Avoid layouts that break at common screen sizes.

---

## 7. AI Governance

### Safe prompts
All AI prompts must be reviewed for educational appropriateness, child safety, and cultural sensitivity. Prompts should never encourage harmful or manipulative behavior.

### Child-safe responses
AI responses must be:
- encouraging
- age-appropriate
- factually grounded
- non-shaming
- privacy-conscious

### Human review process
Any AI-generated educational content or feedback that impacts learning outcomes must be reviewed by a human reviewer before broad release.

### Model update policy
New models or prompt changes must be tested in a controlled environment before deployment. Rollback plans must be available.

### Quality evaluation
AI features must be evaluated for:
- factual accuracy
- tone and appropriateness
- usefulness in learning
- stability of behavior
- privacy and safety

---

## 8. Release Governance
Before any release, the following must be verified:

- All tests pass
- Content has been reviewed
- Audio has been validated
- Performance is acceptable
- Privacy review is complete
- No blocking bugs remain
- Accessibility checks are complete where relevant
- Release notes and rollback steps are prepared

No release should proceed with unresolved critical issues.

---

## 9. Change Management
Every change requires:

- Purpose: why the change is needed
- Impact analysis: what areas of product, content, or engineering are affected
- Testing: unit, widget, integration, or manual validation as appropriate
- Documentation: update public docs, feature notes, or content specs
- Rollback plan: how to revert or disable the change if needed

Changes must be tracked, reviewed, and approved before merge when they affect core learning flows.

---

## 10. Long-Term Maintenance

### Version support
The product should maintain a supported release strategy for both current and previous stable versions for a defined period. Critical bugs and security issues must be addressed promptly.

### Content updates
Content should be reviewed and refreshed regularly to remain accurate, engaging, and age-appropriate.

### Curriculum revisions
Curriculum structure should be revisited periodically to ensure it remains aligned with learning outcomes and user needs.

### Dependency upgrades
Dependencies must be upgraded systematically to reduce risk and preserve compatibility.

### Security updates
Security vulnerabilities must be remediated in a timely and documented way, with priority based on severity.

---

## Governance Summary
The project will succeed only if it remains disciplined, educationally grounded, technically sound, and culturally authentic. This handbook is intended to preserve that direction as the product grows.
