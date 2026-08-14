import 'package:shared_preferences/shared_preferences.dart';

class SpeakingPracticeProgressSnapshot {
  const SpeakingPracticeProgressSnapshot({
    required this.speakingAttempts,
    required this.practiceCompleted,
    required this.favoriteDifficultSounds,
    required this.improvementScore,
  });

  final int speakingAttempts;
  final int practiceCompleted;
  final List<String> favoriteDifficultSounds;
  final int improvementScore;
}

class SpeakingPracticeProgressService {
  Future<SpeakingPracticeProgressSnapshot> recordPracticeAttempt({
    required String targetText,
    required bool completed,
    required String difficulty,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final attempts = (prefs.getInt('speaking_attempts') ?? 0) + 1;
    final practiceCompleted = (prefs.getInt('speaking_practice_completed') ?? 0) + (completed ? 1 : 0);

    final currentSounds = prefs.getStringList('favorite_difficult_sounds') ?? <String>[];
    final favoriteDifficultSounds = <String>{...currentSounds, if (difficulty == 'challenging') targetText}.toList();

    final improvementScore = (practiceCompleted * 10) + (attempts > 0 ? attempts : 0);

    await prefs.setInt('speaking_attempts', attempts);
    await prefs.setInt('speaking_practice_completed', practiceCompleted);
    await prefs.setStringList('favorite_difficult_sounds', favoriteDifficultSounds);

    return SpeakingPracticeProgressSnapshot(
      speakingAttempts: attempts,
      practiceCompleted: practiceCompleted,
      favoriteDifficultSounds: favoriteDifficultSounds,
      improvementScore: improvementScore,
    );
  }
}
