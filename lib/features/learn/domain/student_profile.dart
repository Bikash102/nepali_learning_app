class StudentProfile {
  const StudentProfile({
    required this.userId,
    required this.currentLevel,
    required this.completedLessons,
    required this.masteredLetters,
    required this.difficultLetters,
    required this.vocabularyStrength,
    required this.speakingProgress,
    required this.quizHistory,
    required this.practiceFrequency,
  });

  final String userId;
  final String currentLevel;
  final List<String> completedLessons;
  final List<String> masteredLetters;
  final List<String> difficultLetters;
  final Map<String, double> vocabularyStrength;
  final Map<String, String> speakingProgress;
  final List<double> quizHistory;
  final Map<String, int> practiceFrequency;
}

class LearningEvent {
  const LearningEvent({
    required this.id,
    required this.eventType,
    required this.lessonId,
    required this.timestamp,
    required this.metadata,
    this.isAnonymous = true,
  });

  final String id;
  final String eventType;
  final String lessonId;
  final DateTime timestamp;
  final Map<String, dynamic> metadata;
  final bool isAnonymous;
}

class LearningMetricsSummary {
  const LearningMetricsSummary({
    required this.dailyLearningTimeMinutes,
    required this.weeklyProgressPercent,
    required this.lessonCompletionRate,
    required this.quizAccuracy,
    required this.vocabularyGrowth,
    required this.speakingPracticeFrequency,
    required this.learningStreak,
    required this.difficultAreas,
    required this.recommendations,
  });

  final int dailyLearningTimeMinutes;
  final double weeklyProgressPercent;
  final double lessonCompletionRate;
  final double quizAccuracy;
  final int vocabularyGrowth;
  final int speakingPracticeFrequency;
  final int learningStreak;
  final List<String> difficultAreas;
  final List<String> recommendations;
}

class ParentInsightsReport {
  const ParentInsightsReport({
    required this.weeklySummary,
    required this.wordsLearned,
    required this.lessonsCompleted,
    required this.speakingPractices,
    required this.focusArea,
  });

  final String weeklySummary;
  final int wordsLearned;
  final int lessonsCompleted;
  final int speakingPractices;
  final String focusArea;
}

class TeacherInsightSummary {
  const TeacherInsightSummary({
    required this.studentProgress,
    required this.commonDifficulties,
    required this.lessonCompletion,
    required this.assessmentResults,
  });

  final Map<String, double> studentProgress;
  final List<String> commonDifficulties;
  final double lessonCompletion;
  final Map<String, double> assessmentResults;
}
