# AI Tutor Brain, Conversational Learning & Personalized Teacher System v1

## 1. AI tutor architecture

### Core role
The AI tutor is a patient, encouraging learning companion. It supports children with practice, explanation, conversation, and gentle guidance, but it does not replace parents or human teachers.

### Main components
- AITutorService: handles tutoring requests and response generation.
- ConversationManager: manages conversation modes and turn flow.
- PromptManager: stores and versions system, lesson, culture, and practice prompts.
- LearningContextEngine: uses current lesson, completed lessons, weak areas, and vocabulary history.
- SafetyFilter: ensures child-safe content and approved educational data handling.

### Tutor personality
- Name: Nisha
- Voice style: warm, simple, encouraging, calm
- Teaching style: step-by-step, positive, playful, age-friendly
- Behavior: patient, respectful, never judgmental

---

## 2. Conversation design

### 1. Practice Mode
Goal: help the child practice words and sounds.

Example:
- Child: "कमल"
- AI: "राम्रो! कमल एउटा फूल हो।"
- AI: "अब हामी एउटा वाक्य बनाउँछौं।"

### 2. Question Mode
Goal: ask simple, guided questions.

Example:
- AI: "यो के हो?"
- AI: "तिमीले यो शब्द बोल्न सक्छौ?"

### 3. Story Mode
Goal: tell short Nepali stories with simple language.

Example:
- AI: "आज हामी एक छोटो कथा सुन्नुहोस्।"

### 4. Conversation Mode
Goal: support simple dialogue in Nepali.

Example:
- AI: "नमस्ते! तिमीलाई कस्तो महसुस हुन्छ?"

---

## 3. Language level adaptation

### Beginner
- short sentences
- simple vocabulary
- clear examples

Example:
- "यो के हो?"

### Intermediate
- more varied vocabulary
- simple question-answer flow

Example:
- "तिमीले आज के सिक्यौ?"

### Advanced
- longer prompts and richer conversation

Example:
- "तपाईंलाई नेपालको कुन ठाउँ मन पर्छ?"

---

## 4. Lesson connection

The tutor should always connect to:
- the current lesson
- completed lessons
- weak areas
- vocabulary history

### Example flow
- If the child is learning the letter क, the tutor can say:
  - "तिमीले क अक्षर सिकिरहेकै छौ।"
  - "कका लागि एउटा शब्द सोचौँ: कमल।"

---

## 5. AI teaching flow

### Teaching pattern
1. Encourage the child.
2. Explain the concept in simple language.
3. Give a small practice task.
4. Offer a next step or friendly challenge.

### Example
Child: "कमल"

AI: "राम्रो! कमल एउटा फूल हो।"

AI: "अब हामी यसबाट वाक्य बनाऔँ।"

AI: "कमल फूल beautifu l छ।"

---

## 6. Error correction framework

### Principles
- detect mistakes gently
- explain simply
- give examples
- avoid shame or harsh feedback

### Good responses
- "फेरि प्रयास गरौँ।"
- "धेरै राम्रो प्रयास भयो।"
- "हामी एउटा नयाँ उदाहरण हेर्छौं।"

### Avoid
- harsh correction
- embarrassment
- overly technical explanation

---

## 7. Pronunciation coach connection

The tutor should integrate with:
- voice input
- speech recognition
- pronunciation feedback

### Example
- Child speaks a word
- AI responds with friendly feedback: "धेरै राम्रो! फेरि प्रयास गरौं।"

---

## 8. AI safety framework

### Child-safe responses
- simple language
- positive tone
- no harmful or inappropriate content

### Content filtering
- block unsafe topics
- avoid emotional manipulation
- avoid personal data capture

### Safety rules
- do not request private or sensitive information
- do not impersonate a parent or doctor
- present the tutor as a supportive learning companion
- respect parent controls and consent

---

## 9. Memory system

The tutor may remember only approved educational data such as:
- learning progress
- favorite activities
- difficult topics

### Memory boundaries
- no unnecessary personal history
- no private or sensitive data
- no hidden profiling beyond educational support

---

## 10. Technical architecture

### AITutorService
Responsible for:
- receiving user prompts
- choosing the correct mode
- getting context from lesson state
- returning tutor responses

### ConversationManager
Responsible for:
- maintaining turn flow
- switching between practice, question, story, and conversation modes
- keeping the interaction natural and age-friendly

### PromptManager
Responsible for:
- storing system prompts
- storing lesson prompts
- storing culture prompts
- storing practice prompts
- maintaining version control

### LearningContextEngine
Responsible for:
- combining current lesson, completed lessons, weak areas, and vocabulary history
- adapting response difficulty and content

### SafetyFilter
Responsible for:
- inspecting prompts and responses
- filtering unsafe or inappropriate content
- ensuring the tutor stays child-appropriate

---

## 11. Prompt system

### Prompt types
- system prompts: overall tutor behavior
- lesson prompts: current lesson-specific guidance
- culture prompts: cultural context and respectful examples
- practice prompts: exercises and review tasks

### Prompt versioning
- each prompt should be versioned
- changes should be reviewed before release
- prompts should be tested for safety and quality

---

## 12. Offline future

### Future support
- basic offline tutor mode
- cached conversations
- downloaded lessons

### Benefit
Children can continue learning even when connectivity is limited.

---

## 13. Testing plan

### Verify
- correct answers
- safe responses
- age suitability
- language accuracy
- helpfulness and encouragement

### Suggested testing methods
- unit tests for prompt and context logic
- widget tests for conversation UI
- integration tests for tutor flow and safety filters
