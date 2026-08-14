import 'dart:convert';

import 'package:flutter/services.dart';

class UniversalLessonItem {
  const UniversalLessonItem({
    required this.id,
    required this.category,
    required this.level,
    required this.character,
    required this.pronunciation,
    required this.word,
    required this.meaning,
    required this.image,
    required this.audio,
    required this.animationType,
    required this.exampleSentence,
    required this.difficulty,
    required this.order,
    required this.completionStatus,
  });

  final String id;
  final String category;
  final String level;
  final String character;
  final String pronunciation;
  final String word;
  final String meaning;
  final String image;
  final String audio;
  final String animationType;
  final String exampleSentence;
  final String difficulty;
  final int order;
  final bool completionStatus;

  factory UniversalLessonItem.fromJson(Map<String, dynamic> json) {
    return UniversalLessonItem(
      id: json['id']?.toString() ?? '',
      category: json['category']?.toString() ?? 'general',
      level: json['level']?.toString() ?? 'beginner',
      character: json['character']?.toString() ?? '',
      pronunciation: json['pronunciation']?.toString() ?? '',
      word: json['word']?.toString() ?? '',
      meaning: json['meaning']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      audio: json['audio']?.toString() ?? '',
      animationType: json['animationType']?.toString() ?? 'celebration',
      exampleSentence: json['exampleSentence']?.toString() ?? '',
      difficulty: json['difficulty']?.toString() ?? 'beginner',
      order: int.tryParse(json['order']?.toString() ?? '0') ?? 0,
      completionStatus: json['completionStatus'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'level': level,
      'character': character,
      'pronunciation': pronunciation,
      'word': word,
      'meaning': meaning,
      'image': image,
      'audio': audio,
      'animationType': animationType,
      'exampleSentence': exampleSentence,
      'difficulty': difficulty,
      'order': order,
      'completionStatus': completionStatus,
    };
  }
}

class ContentAssetManagementService {
  Future<List<UniversalLessonItem>> loadItems({required String assetPath}) async {
    final jsonString = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(jsonString);

    if (decoded is List) {
      return decoded
          .whereType<Map>()
          .map((entry) => UniversalLessonItem.fromJson(Map<String, dynamic>.from(entry)))
          .toList();
    }

    if (decoded is Map<String, dynamic> && decoded.containsKey('items')) {
      final items = decoded['items'];
      if (items is List) {
        return items
            .whereType<Map>()
            .map((entry) => UniversalLessonItem.fromJson(Map<String, dynamic>.from(entry)))
            .toList();
      }
    }

    return const [];
  }

  List<String> missingRequiredFields(UniversalLessonItem item) {
    final missing = <String>[];
    if (item.word.trim().isEmpty) missing.add('word');
    if (item.meaning.trim().isEmpty) missing.add('meaning');
    if (item.image.trim().isEmpty) missing.add('image');
    if (item.audio.trim().isEmpty) missing.add('audio');
    if (item.exampleSentence.trim().isEmpty) missing.add('exampleSentence');
    return missing;
  }

  bool isReadyForApproval(UniversalLessonItem item) {
    return missingRequiredFields(item).isEmpty && item.completionStatus;
  }
}
