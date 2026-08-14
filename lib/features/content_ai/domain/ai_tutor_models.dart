class TutorPersona {
  const TutorPersona({
    required this.name,
    required this.personality,
    required this.encouragementStyle,
    required this.ageAppropriateTone,
  });

  final String name;
  final List<String> personality;
  final String encouragementStyle;
  final bool ageAppropriateTone;
}

class TutorTurn {
  const TutorTurn({
    required this.role,
    required this.message,
    required this.safetyLevel,
    required this.nextAction,
  });

  final String role;
  final String message;
  final String safetyLevel;
  final String nextAction;
}

class TutorContext {
  const TutorContext({
    required this.ageGroup,
    required this.skillLevel,
    required this.learningPace,
    required this.interests,
    required this.previousMistakes,
    required this.currentLessonId,
    required this.isOffline,
  });

  final String ageGroup;
  final String skillLevel;
  final String learningPace;
  final List<String> interests;
  final List<String> previousMistakes;
  final String currentLessonId;
  final bool isOffline;
}

class TutorResponse {
  const TutorResponse({
    required this.turns,
    required this.suggestions,
    required this.nextLessonHint,
    required this.shouldEscalate,
  });

  final List<TutorTurn> turns;
  final List<String> suggestions;
  final String nextLessonHint;
  final bool shouldEscalate;
}
