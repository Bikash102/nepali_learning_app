import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/content_pack.dart';

class ContentLoader {
  ContentLoader({this.assetPath = 'assets/content/level1_pack.json'});

  final String assetPath;

  Future<ContentPack> loadPack() async {
    final jsonString = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    return ContentPack(
      id: decoded['id']?.toString() ?? 'default-pack',
      name: decoded['name']?.toString() ?? 'Default Pack',
      version: decoded['version']?.toString() ?? '1.0.0',
      description: decoded['description']?.toString() ?? '',
      lessons: (decoded['lessons'] as List<dynamic>? ?? const [])
          .map((entry) => LessonContent.fromJson(Map<String, dynamic>.from(entry as Map)))
          .toList(),
    );
  }

  Future<List<LessonContent>> loadLessons() async {
    final pack = await loadPack();
    return pack.lessons;
  }
}
