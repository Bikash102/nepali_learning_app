import 'package:flutter/material.dart';

class AppIcons {
  AppIcons._();

  static const IconData lesson = Icons.menu_book;
  static const IconData reward = Icons.emoji_events;
  static const IconData mission = Icons.flag;
  static const IconData progress = Icons.insights;
  static const IconData speaking = Icons.record_voice_over;
  static const IconData quiz = Icons.quiz;
  static const IconData home = Icons.home;
  static const IconData parent = Icons.family_restroom;

  static IconData forPurpose(String purpose) {
    switch (purpose.toLowerCase()) {
      case 'lesson':
        return lesson;
      case 'reward':
        return reward;
      case 'mission':
        return mission;
      case 'progress':
        return progress;
      case 'speaking':
        return speaking;
      case 'quiz':
        return quiz;
      case 'parent':
        return parent;
      default:
        return home;
    }
  }
}
