# Parent Dashboard, Teacher Portal & Family Learning Ecosystem v1

## 1. User role architecture

### Child User
- Learns through lessons, games, speaking, and reading.
- Keeps the experience at the center.
- Receives support from parents and teachers without losing agency.

### Parent User
- Views child progress and weekly insights.
- Sets support controls such as screen time, voice access, goals, and safety restrictions.
- Encourages family learning activities.

### Teacher User
- Creates classrooms and adds students.
- Assigns lessons and reviews progress.
- Provides feedback and supports classroom growth.

### School Admin
- Manages school-level subscriptions and teacher accounts.
- Supports curriculum alignment and reporting.

### Community Partner
- Hosts cultural events and community learning challenges.
- Helps connect learning with real-world Nepali culture.

---

## 2. Parent dashboard design

### Visible information
- Child profile
- Learning level
- Completed lessons
- Vocabulary learned
- Reading progress
- Speaking progress
- Achievements

### Example weekly insight
This week:
- Learned 15 new words
- Completed 3 lessons
- Practiced क and ख sounds

---

## 3. Teacher portal design

### Supported actions
- Create classroom
- Add students
- Assign lessons
- Review progress
- Provide feedback

### Classroom management
- Class groups
- Learning assignments
- Progress dashboard
- Achievement tracking

---

## 4. Family learning features

### Family mode activities
- Parent-child practice
- Story reading together
- Culture exploration
- Vocabulary challenges

### Family goal
- Support the learner without controlling the learner.

---

## 5. Data models

### ParentProfileModel
```dart
class ParentProfileModel {
  final String id;
  final String name;
  final String email;
  final String childId;
  final String childName;
  final int childAge;
  final String learningLevel;
  final bool parentConsent;
  final Map<String, dynamic> preferences;
}
```

### TeacherModel
```dart
class TeacherModel {
  final String id;
  final String name;
  final String email;
  final String schoolId;
  final String role;
}
```

### ClassroomModel
```dart
class ClassroomModel {
  final String id;
  final String name;
  final String teacherId;
  final List<String> studentIds;
  final List<String> lessonIds;
}
```

### AssignmentModel
```dart
class AssignmentModel {
  final String id;
  final String title;
  final String description;
  final String classroomId;
  final DateTime dueDate;
  final List<String> lessonIds;
  final List<String> assignedTo;
}
```

### ReportModel
```dart
class ReportModel {
  final String id;
  final String userId;
  final String type;
  final String summary;
  final DateTime generatedAt;
  final Map<String, dynamic> metrics;
}
```

---

## 6. Implementation roadmap

### Phase 1
- Parent dashboard screen
- Teacher dashboard screen
- Weekly progress report screen

### Phase 2
- Classroom and assignment models
- Notifications for assignment and achievement updates
- Parent consent and permission handling

### Phase 3
- Real school and community integrations
- Advanced reports and shared family activities
