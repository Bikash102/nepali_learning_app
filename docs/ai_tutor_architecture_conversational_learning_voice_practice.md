# AI Tutor Architecture, Conversational Learning & Voice-Based Language Practice

## 1. AI tutor vision
Create a friendly Nepali AI teacher that feels patient, positive, encouraging, and culturally aware.

### Example greeting
नमस्ते! आज हामी नयाँ नेपाली शब्द सिकौँ।

The tutor should feel like a supportive learning companion, not a cold chatbot.

---

## 2. AI tutor modes

### Mode 1: Beginner Alphabet Tutor
Teaches:
- letters
- sounds
- writing

### Mode 2: Vocabulary Tutor
Teaches:
- words
- meanings
- examples

### Mode 3: Conversation Tutor
Practices:
- daily conversations
- simple speaking routines
- real-life phrases

### Mode 4: Story Tutor
Supports:
- interactive storytelling
- comprehension questions
- vocabulary in context

### Mode 5: Culture Tutor
Explains:
- Nepal
- festivals
- history
- traditions

These modes should work together so the tutor can shift from skill-building to cultural learning naturally.

---

## 3. Conversation engine
The tutor should support a simple and structured conversation loop.

### Flow
Child input: voice or text
  ↓
Language understanding
  ↓
Learning context
  ↓
AI response
  ↓
Feedback

### Design principle
The tutor should respond in ways that teach, encourage, and support progress rather than simply answering questions.

---

## 4. Voice conversation system

### Supported capabilities
- speech-to-text
- text-to-speech
- voice recognition
- pronunciation analysis

### Flow
Child speaks Nepali
  ↓
AI understands the speech
  ↓
AI responds with guidance or encouragement
  ↓
Child improves pronunciation and confidence

### Recommended experience
The tutor should be able to:
- listen to a child’s pronunciation
- give immediate feedback
- suggest a repeat attempt
- praise progress gently

---

## 5. Pronunciation correction
The tutor should help children improve pronunciation without being discouraging.

### Example
Child says: कमल

AI response: धेरै राम्रो! अब 'क' को आवाज अझ स्पष्ट बनाऔँ।

### What the tutor should evaluate
- sound accuracy
- letter pronunciation
- word pronunciation
- sentence speaking

### Design principle
Feedback should be encouraging, specific, and actionable.

---

## 6. Learning memory system
The AI tutor should remember relevant learner context so it can personalize support.

### What the AI should remember
- completed lessons
- weak letters
- vocabulary level
- common mistakes
- interests

### Recommended model
LearningContext

This makes the tutor feel connected to the child’s real progress rather than generic.

---

## 7. Personalized teaching
The tutor should adapt its teaching style to the learner’s current level.

### Example adaptation
Beginner:
- यो के हो?

Advanced:
- यसको बारेमा एउटा वाक्य बनाऊ।

### Personalization dimensions
- difficulty
- vocabulary
- questions
- practice flow

This helps the tutor remain useful across a wide range of learners.

---

## 8. AI safety system
The tutor must be safe, child-appropriate, and supportive.

### Required safeguards
- child-safe responses
- no harmful content
- parent controls
- age filtering
- no emotional dependency or manipulative behavior

### Design principle
The AI should assist learning and emotional support, but should not replace real human relationships.

---

## 9. AI personality design
The tutor should have a clear and lovable character.

### Example character
नेपाली गुरु

### Traits
- friendly
- funny
- helpful
- respectful

The personality should make the experience memorable without being distracting.

---

## 10. AI content grounding
The tutor must rely on verified educational content instead of inventing facts.

### Grounding sources
- verified Nepali database
- approved lessons
- cultural sources
- reviewed educational content

### Avoid
- incorrect information
- invented history
- wrong pronunciation

The tutor should be grounded in approved content and structured educational data.

---

## 11. Technical architecture
Flutter App
  ↓
Voice Layer
  ↓
AI Conversation Engine
  ↓
Learning Database
  ↓
Recommendation Engine

This architecture keeps the mobile app experience smooth while the backend AI system handles conversation and personalization.

---

## 12. Database models

### AITutorSession
Tracks the live tutoring interaction.

### ConversationHistory
Stores conversation content and context.

### PronunciationScore
Tracks speaking accuracy and confidence.

### LearningMemory
Stores learner preferences, weaknesses, progress, and prior interactions.

### AIRecommendation
Stores the tutor’s next recommended action or practice activity.

These models make the tutor stateful, adaptive, and measurable.

---

## 13. Offline and online strategy

### Online mode
Advanced AI conversation and dynamic feedback.

### Offline mode
Basic lessons, pre-recorded practice, and simple exercises.

### Benefit
The product remains useful even when the child cannot rely on constant connectivity.

---

## 14. AI cost optimization
AI costs should be managed carefully.

### Main cost drivers
- API usage
- voice generation cost
- cloud processing

### Cost strategy
Use AI where it creates maximum learning value:
- pronunciation feedback
- personalization
- conversation practice
- adaptive guidance

Keep simpler educational interactions in the app where possible.

---

## 15. Implementation roadmap

### Phase 1: Rule-based tutor
- simple scripted responses
- guided practice
- basic lesson support

### Phase 2: AI text tutor
- text-based conversational support
- personalized responses
- memory of progress

### Phase 3: Voice conversation
- speech-to-text and text-to-speech
- pronunciation feedback
- voice-based practice

### Phase 4: Advanced personalized AI teacher
- fully adaptive tutoring experience
- richer memory and personalization
- stronger learning outcomes

---

## 16. Future AI vision
The long-term vision is an AI tutor that can:
- guide children through daily learning
- adapt in real time to their confidence and struggle points
- support parents and teachers with insights
- make language learning feel personal and encouraging

The AI tutor should become an assistant for learning, not a replacement for empathy, human teaching, or family connection.
