class LessonTemplate {
  const LessonTemplate({
    required this.id,
    required this.title,
    required this.nepaliText,
    required this.romanization,
    required this.englishMeaning,
    required this.audio,
    required this.illustration,
    required this.difficulty,
    required this.estimatedDuration,
    required this.xpReward,
    required this.prerequisites,
    required this.tags,
  });

  final String id;
  final String title;
  final String nepaliText;
  final String romanization;
  final String englishMeaning;
  final String audio;
  final String illustration;
  final String difficulty;
  final int estimatedDuration;
  final int xpReward;
  final List<String> prerequisites;
  final List<String> tags;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'nepaliText': nepaliText,
      'romanization': romanization,
      'englishMeaning': englishMeaning,
      'audio': audio,
      'illustration': illustration,
      'difficulty': difficulty,
      'estimatedDuration': estimatedDuration,
      'xpReward': xpReward,
      'prerequisites': prerequisites,
      'tags': tags,
      'activities': [
        {'type': 'learn', 'title': 'Meet the sound'},
        {'type': 'listen', 'title': 'Hear the sound'},
        {'type': 'repeat', 'title': 'Repeat it'},
        {'type': 'multipleChoice', 'title': 'Choose the sound', 'options': ['A', 'B', 'C'], 'correctAnswer': 'A'},
      ],
    };
  }
}
