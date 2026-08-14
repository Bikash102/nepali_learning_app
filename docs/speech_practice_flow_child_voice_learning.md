# Speech Practice Flow for Child Voice Learning

## Core learning loop

बच्चाले देख्छ
↓
अ
↓
AI आवाज:
"अ"
↓
बच्चाले बोल्छ
↓
AI सुन्छ
↓
उच्चारण जाँच गर्छ
↓
सुधार सुझाव दिन्छ
↓
Progress update हुन्छ

This flow creates a simple and powerful voice-learning loop for children.

---

## 1. Screen experience

### Step 1: Child sees the target sound or letter
Example:
- अ
- क
- कमल

The child sees the target clearly on screen.

### Step 2: AI speaks the target
The app plays a native Nepali voice:
- "अ"
- "क"
- "कमल"

The child listens first.

### Step 3: Child repeats the target
The child speaks the sound, word, or sentence aloud.

### Step 4: AI listens and evaluates
The speech engine checks:
- pronunciation accuracy
- clarity
- sound matching
- completeness of the spoken target

### Step 5: AI gives feedback
The tutor responds with:
- encouragement
- one clear correction
- an action for retry

Example:
"धेरै राम्रो! अब 'अ' अझ स्पष्ट बोल्नुहोस्।"

### Step 6: Progress is updated
The app records:
- attempts
- accuracy score
- confidence level
- completed practice

---

## 2. Interaction design principles

### Child-friendly
- large buttons
- simple instructions
- cheerful audio feedback
- visual progress states

### Educationally supportive
- no harsh correction
- always positive tone
- short feedback messages
- guided retry loops

### Developmentally appropriate
- one skill at a time
- short practice rounds
- repeated reinforcement

---

## 3. Example interaction

### Letter practice
1. Screen shows: अ
2. AI says: "अ"
3. Child repeats: "अ"
4. AI checks pronunciation
5. AI says: "धेरै राम्रो! अब अझ स्पष्ट बोल्नुहोस्।"
6. App updates progress

### Word practice
1. Screen shows: कमल
2. AI says: "कमल"
3. Child repeats: "कमल"
4. AI checks word accuracy
5. AI says: "धेरै राम्रो! 'क' को आवाज अझ स्पष्ट बनाऔँ।"
6. App records the attempt

---

## 4. Feedback model

### Positive feedback
Use when the child is close to correct.
Example:
- धेरै राम्रो!
- राम्रो प्रयास!
- राम्रो सुना!

### Corrective feedback
Use when the child needs adjustment.
Example:
- 'क' को आवाज अझ स्पष्ट बनाऔँ।
- 'आ' लामो बोल्नुहोस्।
- शब्दको अन्तिम अक्षर राम्रो बोल्नुहोस्।

### Encouragement
Use after repeated attempts.
Example:
- तपाईंले राम्रो progres गरेको छ।
- फेरि प्रयास गरौं।

---

## 5. Progress tracking
The app should track:
- completed rounds
- pronunciation score
- repeated mistakes
- mastered sounds
- confidence trend

### Suggested progress states
- New
- Practicing
- Improving
- Mastered

---

## 6. Suggested Flutter UI flow

### Screen components
- target display card
- play audio button
- microphone button
- feedback card
- retry button
- progress indicator

### Visual state flow
- idle: waiting for child to start
- listening: speech recognition active
- analyzing: scoring in progress
- result: feedback shown

---

## 7. Suggested backend logic

### Input flow
User taps microphone
↓
Audio capture
↓
Speech-to-text conversion
↓
Pronunciation analysis
↓
Feedback generation
↓
Progress update

### Output flow
AI voice playback
↓
Child attempts pronunciation
↓
AI feedback and guidance

---

## 8. Implementation roadmap

### Phase 1
- static letter display
- AI voice playback
- microphone input
- basic feedback

### Phase 2
- pronunciation scoring
- progress tracking
- retry guidance

### Phase 3
- adaptive difficulty
- personalized recommendations
- story-based voice practice

---

## 9. Product goal
The goal is to turn each practice round into a short, joyful, and measurable learning experience where the child can hear, speak, improve, and feel successful.
