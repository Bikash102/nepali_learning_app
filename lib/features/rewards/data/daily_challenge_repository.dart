import 'package:shared_preferences/shared_preferences.dart';
import '../domain/daily_challenge_progress.dart';

class DailyChallengeRepository {
  static const _storageKey = 'daily_challenge_progress';

  Future<DailyChallengeProgress> getProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const DailyChallengeProgress(
        completedChallengeIds: [],
        streak: 0,
        lastCompletedAt: null,
      );
    }

    final parts = raw.split('|');
    final completed = parts.isEmpty ? <String>[] : parts[0].split(',').where((value) => value.isNotEmpty).toList();
    final streak = int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0;
    final lastCompletedAt = parts.length > 2 && parts[2].isNotEmpty ? DateTime.parse(parts[2]) : null;

    return DailyChallengeProgress(
      completedChallengeIds: completed,
      streak: streak,
      lastCompletedAt: lastCompletedAt,
    );
  }

  Future<void> saveProgress(DailyChallengeProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    final payload = [
      progress.completedChallengeIds.join(','),
      progress.streak.toString(),
      progress.lastCompletedAt?.toIso8601String() ?? '',
    ].join('|');
    await prefs.setString(_storageKey, payload);
  }
}
