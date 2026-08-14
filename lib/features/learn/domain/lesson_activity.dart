enum LessonActivityType {
  learn,
  listen,
  repeat,
  match,
  trace,
  multipleChoice,
  dragAndDrop,
  speakingPractice,
  review,
  miniQuiz,
}

extension LessonActivityTypeX on LessonActivityType {
  String get value => switch (this) {
        LessonActivityType.learn => 'learn',
        LessonActivityType.listen => 'listen',
        LessonActivityType.repeat => 'repeat',
        LessonActivityType.match => 'match',
        LessonActivityType.trace => 'trace',
        LessonActivityType.multipleChoice => 'multipleChoice',
        LessonActivityType.dragAndDrop => 'dragAndDrop',
        LessonActivityType.speakingPractice => 'speakingPractice',
        LessonActivityType.review => 'review',
        LessonActivityType.miniQuiz => 'miniQuiz',
      };

  static LessonActivityType fromValue(String value) {
    return switch (value) {
      'learn' => LessonActivityType.learn,
      'listen' => LessonActivityType.listen,
      'repeat' => LessonActivityType.repeat,
      'match' => LessonActivityType.match,
      'trace' => LessonActivityType.trace,
      'multipleChoice' => LessonActivityType.multipleChoice,
      'dragAndDrop' => LessonActivityType.dragAndDrop,
      'speakingPractice' => LessonActivityType.speakingPractice,
      'review' => LessonActivityType.review,
      'miniQuiz' => LessonActivityType.miniQuiz,
      _ => LessonActivityType.learn,
    };
  }
}

class LessonActivity {
  const LessonActivity({
    required this.type,
    this.title,
    this.prompt,
    this.description,
    this.options = const [],
    this.correctAnswer,
    this.audio,
    this.image,
  });

  final LessonActivityType type;
  final String? title;
  final String? prompt;
  final String? description;
  final List<String> options;
  final String? correctAnswer;
  final String? audio;
  final String? image;

  factory LessonActivity.fromJson(Map<String, dynamic> json) {
    return LessonActivity(
      type: LessonActivityTypeX.fromValue(json['type']?.toString() ?? 'learn'),
      title: json['title']?.toString(),
      prompt: json['prompt']?.toString(),
      description: json['description']?.toString(),
      options: (json['options'] as List<dynamic>?)?.map((entry) => entry.toString()).toList() ?? const [],
      correctAnswer: json['correctAnswer']?.toString(),
      audio: json['audio']?.toString(),
      image: json['image']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type.value,
      'title': title,
      'prompt': prompt,
      'description': description,
      'options': options,
      'correctAnswer': correctAnswer,
      'audio': audio,
      'image': image,
    };
  }
}
