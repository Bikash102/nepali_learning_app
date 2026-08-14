class ContentPack {
  const ContentPack({
    required this.id,
    required this.name,
    required this.version,
    required this.lessons,
    this.description = '',
  });

  final String id;
  final String name;
  final String version;
  final List<LessonContent> lessons;
  final String description;
}

class LessonContent {
  const LessonContent({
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
    required this.activities,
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
  final List<Map<String, dynamic>> activities;

  factory LessonContent.fromJson(Map<String, dynamic> json) {
    return LessonContent(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      nepaliText: json['nepaliText']?.toString() ?? '',
      romanization: json['romanization']?.toString() ?? '',
      englishMeaning: json['englishMeaning']?.toString() ?? '',
      audio: json['audio']?.toString() ?? '',
      illustration: json['illustration']?.toString() ?? '',
      difficulty: json['difficulty']?.toString() ?? 'beginner',
      estimatedDuration: int.tryParse(json['estimatedDuration']?.toString() ?? '0') ?? 0,
      xpReward: int.tryParse(json['xpReward']?.toString() ?? '0') ?? 0,
      prerequisites: (json['prerequisites'] as List<dynamic>?)?.map((entry) => entry.toString()).toList() ?? const [],
      tags: (json['tags'] as List<dynamic>?)?.map((entry) => entry.toString()).toList() ?? const [],
      activities: (json['activities'] as List<dynamic>?)?.map((entry) => Map<String, dynamic>.from(entry as Map)).toList() ?? const [],
    );
  }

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
      'activities': activities,
    };
  }
}
