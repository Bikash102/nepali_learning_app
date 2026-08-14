# v1 QA Execution Sheet

Project: Nepali Learning App
Release Scope: v1 Launch Readiness
Execution Date: ____________________
QA Lead: ____________________

Instructions:
- Run each test exactly as written.
- Mark Pass/Fail after execution.
- Attach screenshot or video evidence for each failed test.
- Create a Defect ID for every Fail and link to tracker.

| Test ID | Feature | Test Steps | Expected Result | Pass/Fail | Tester | Device | Build Version | Evidence/Screenshot | Defect ID |
|---|---|---|---|---|---|---|---|---|---|
| V1-QA-001 | Lesson audio playback | 1) Open app 2) Select profile 3) Start vowel, consonant, and vocabulary lessons 4) Tap every Play/Audio control in lesson flow and cards | Each audio control plays the correct lesson-specific sound with no silent no-op |  |  |  |  |  |  |
| V1-QA-002 | Lesson image/media coverage | 1) Open Featured Lessons, Word Builder, Stories & Culture, Gamified Learning 2) Open multiple lessons in each 3) Verify visual assets implied by lesson content appear | Required visuals render for all v1 lessons; no blank/missing media states |  |  |  |  |  |  |
| V1-QA-003 | Speaking practice recording reliability | 1) On physical Android and iOS devices open Speaking Practice 2) Grant mic permission 3) Record/Stop/Replay/Delete 10+ cycles 4) Background app and resume, repeat | Recording lifecycle is stable, replay works, delete works, no crash or file-path failure |  |  |  |  |  |  |
| V1-QA-004 | Learning journey progression validity | 1) Complete prerequisite lessons for first worlds 2) Open Learning Journey 3) Verify locked/current/unlocked/completed transitions after each completion | World status reflects real completion and progression remains achievable with v1 content |  |  |  |  |  |  |
| V1-QA-005 | Core quiz completion integrity | 1) In lesson quiz, intentionally pick wrong answer first 2) Attempt Continue 3) Retry with right answer 4) Complete lesson | Completion behavior is deterministic and matches v1 rule for quiz correctness |  |  |  |  |  |  |
| V1-QA-006 | Quiz option quality and uniqueness | 1) Run quiz steps across 30+ lessons 2) Capture options shown for each question 3) Check for duplicates/irrelevant distractors | Options are unique, relevant, and free of confusing duplicates |  |  |  |  |  |  |
| V1-QA-007 | Progress persistence durability | 1) Complete several lessons 2) Force-close app 3) Reboot device 4) Reopen app 5) Verify progress and streak 6) Repeat from prior build state | Progress/streak load correctly with no crash or unexpected reset |  |  |  |  |  |  |
| V1-QA-008 | Session resume reliability | 1) Start lesson 2) Advance to mid-step 3) Kill app 4) Reopen and resume 5) Repeat across multiple lessons | Resume returns to correct lesson step and completion state consistently |  |  |  |  |  |  |
| V1-QA-009 | Mic permission denial and recovery | 1) Deny mic permission 2) Attempt record 3) Permanently deny 4) Reopen screen 5) Enable in OS settings 6) Retry | Clear guidance is shown; no crash; recording works after permission recovery |  |  |  |  |  |  |
| V1-QA-010 | Recorder UI state correctness | 1) Rapidly alternate Record/Stop/Retry/Complete 2) Navigate away/back 3) Repeat interaction sequence | Controls always match actual recording state; no disabled dead-end states |  |  |  |  |  |  |
| V1-QA-011 | Child-safe home navigation boundaries | 1) From child profile, open every Home card 2) Enter parent/education/content preview areas 3) Return to child learning path | Child flow remains clear and safe; advanced areas do not break or derail child usage |  |  |  |  |  |  |
| V1-QA-012 | End-to-end offline learning | 1) Enable airplane mode 2) Cold start app 3) Complete profile -> lesson -> quiz -> speaking -> progress loop | Core v1 loop works fully offline with no blocking dependency on network |  |  |  |  |  |  |
| V1-QA-013 | Top-level route navigation smoke | 1) Tap every Home entry card/button once 2) Validate open screen 3) Use back navigation to Home each time | Every top-level entry opens valid screen and back-stack behavior is predictable |  |  |  |  |  |  |
| V1-QA-014 | Profile isolation and switching | 1) Use Profile A and complete lessons 2) Switch to Profile B 3) Verify dashboard/progress 4) Switch back to A | Profile behavior matches v1 expectation with no unintended cross-profile confusion |  |  |  |  |  |  |
| V1-QA-015 | Accessibility semantics for tappables | 1) Enable VoiceOver/TalkBack 2) Traverse Home, cards, buttons, chips 3) Validate labels and action announcements | Interactive elements are announced clearly in logical reading order |  |  |  |  |  |  |
| V1-QA-016 | Text scale and readability | 1) Set OS text size to largest accessibility setting 2) Test Home, Lesson, Quiz, Speaking, Progress screens | Text remains readable without overlap/truncation of critical actions |  |  |  |  |  |  |
| V1-QA-017 | Runtime performance under session load | 1) On mid-range device run 20-minute session 2) Navigate Home repeatedly 3) Open lessons/quizzes/progress/journey screens | No major jank, freezes, or long hangs during normal v1 usage |  |  |  |  |  |  |
| V1-QA-018 | Crash-free end-to-end smoke | 1) Fresh install 2) Complete one full flow: profile -> lesson -> quiz -> speaking -> progress 3) Repeat on Android and iOS | Zero crashes and no blocking exceptions in complete v1 loop |  |  |  |  |  |  |

## Execution Summary

- Total Tests: 18
- Passed: ______
- Failed: ______
- Blocked: ______
- Not Run: ______
- Critical Failures: ______
- High Failures: ______
- Medium Failures: ______

Release Recommendation:
- Go
- No-Go

Approver: ____________________
Date: ____________________
