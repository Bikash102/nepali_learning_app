import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../application/achievement_service.dart';
import '../application/streak_service.dart';
import '../domain/achievement.dart';
import '../domain/learning_streak.dart';

class StreakCard extends StatefulWidget {
  const StreakCard({super.key});

  @override
  State<StreakCard> createState() => _StreakCardState();
}

class _StreakCardState extends State<StreakCard> with SingleTickerProviderStateMixin {
  final StreakService _service = StreakService();
  final AchievementService _achievementService = AchievementService();
  LearningStreak? _streak;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _loadStreak();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadStreak() async {
    final streak = await _service.getCurrentStreak();
    if (!mounted) return;
    setState(() {
      _streak = streak;
    });
    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final streak = _streak;
    if (streak == null) {
      return const SizedBox.shrink();
    }

    final progressValue = (streak.currentStreak / 3).clamp(0.0, 1.0);
    final milestone = _service.milestoneLabel(streak.currentStreak);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: 0.96 + (0.04 * _controller.value),
          child: child,
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xFFFFD54F), Color(0xFFFF8A00)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('🔥', style: TextStyle(fontSize: 30)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Learning streak',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.brown),
                      ),
                      Text(
                        '${streak.currentStreak} days learning!',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.brown),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              streak.streakStatus,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.brown),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progressValue,
                minHeight: 8,
                backgroundColor: Colors.white.withValues(alpha: 0.35),
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              milestone,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.brown),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final previousAchievements = await _achievementService.getAchievements();
                  final updated = await _service.recordLearningActivity();
                  final updatedAchievements = await _achievementService.recordStreakEvent(updated.currentStreak);
                  if (!mounted) return;
                  setState(() => _streak = updated);
                  await _showUnlockCelebration(previousAchievements, updatedAchievements);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepOrange,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Keep the streak going!'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showUnlockCelebration(
    List<Achievement> previousAchievements,
    List<Achievement> updatedAchievements,
  ) async {
    final newlyUnlocked = updatedAchievements.where((achievement) {
      final wasUnlockedBefore = previousAchievements.any(
        (previous) => previous.id == achievement.id && previous.status == 'unlocked',
      );
      return achievement.status == 'unlocked' && !wasUnlockedBefore;
    }).toList();

    if (newlyUnlocked.isEmpty) {
      return;
    }

    try {
      await SystemSound.play(SystemSoundType.alert);
    } catch (_) {}

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        final achievement = newlyUnlocked.first;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🔥', style: TextStyle(fontSize: 36)),
                const SizedBox(height: 8),
                const Text('Streak unlocked!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(achievement.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(achievement.description),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Awesome!'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
