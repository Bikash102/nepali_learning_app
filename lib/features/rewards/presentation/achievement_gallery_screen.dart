import 'package:flutter/material.dart';

import '../../learn/application/progress_use_case.dart';
import '../../learn/data/content_repository.dart';
import '../../profile/data/profile_repository.dart';
import '../application/achievement_service.dart';
import '../application/streak_service.dart';
import '../data/achievement_repository.dart';
import '../domain/achievement.dart';

class AchievementGalleryScreen extends StatefulWidget {
  const AchievementGalleryScreen({super.key});

  @override
  State<AchievementGalleryScreen> createState() => _AchievementGalleryScreenState();
}

class _AchievementGalleryScreenState extends State<AchievementGalleryScreen> {
  final AchievementService _achievementService = AchievementService(
    repository: AchievementRepository(),
    progressUseCase: ProgressUseCase(),
  );
  final ProfileRepository _profileRepository = ProfileRepository();
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  final ContentRepository _contentRepository = ContentRepository();
  final StreakService _streakService = StreakService();
  String _profileName = 'Aarav';
  List<Achievement> _achievements = const [];
  int _completedLessons = 0;
  int _totalLessons = 0;
  int _xp = 0;
  int _stars = 0;
  int _currentStreak = 0;
  double _learningJourneyProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final profile = await _profileRepository.getProfile();
    final progressItems = await _progressUseCase.getAllProgress();
    final completedCount = progressItems.where((item) => item.completed).length;
    final totalLessons = _contentRepository.getAllLessons().length;
    final streak = await _streakService.getCurrentStreak();
    final achievements = await _achievementService.refreshFromProgress();
    if (!mounted) return;
    setState(() {
      _profileName = profile ?? 'Aarav';
      _achievements = achievements;
      _completedLessons = completedCount;
      _totalLessons = totalLessons;
      _xp = completedCount * 10;
      _stars = completedCount;
      _currentStreak = streak.currentStreak;
      _learningJourneyProgress = totalLessons == 0
          ? 0.0
          : (completedCount / totalLessons).clamp(0.0, 1.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final unlocked = _achievements.where((item) => item.status == 'unlocked').toList();
    final locked = _achievements.where((item) => item.status != 'unlocked').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievement Gallery'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileCard(),
              const SizedBox(height: 20),
              const Text('Achievements', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  _CategoryChip(label: 'Learning', color: Colors.indigo),
                  _CategoryChip(label: 'Practice', color: Colors.teal),
                  _CategoryChip(label: 'Consistency', color: Colors.orange),
                  _CategoryChip(label: 'Culture', color: Colors.pink),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Unlocked', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (unlocked.isEmpty)
                const Text('No badges unlocked yet. Keep learning!')
              else
                ...unlocked.map((achievement) => _AchievementTile(achievement: achievement)),
              const SizedBox(height: 20),
              const Text('Locked', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...locked.map((achievement) => _AchievementTile(achievement: achievement)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    final unlockedCount = _achievements.where((item) => item.status == 'unlocked').length;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF7C4DFF), Color(0xFF4FC3F7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_profileName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          const Text('Learning journey', style: TextStyle(fontSize: 16, color: Colors.white70)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            children: [
              _StatChip(label: 'Level 1', icon: Icons.emoji_events),
              _StatChip(label: 'XP $_xp', icon: Icons.star),
              _StatChip(label: '$_stars stars', icon: Icons.auto_awesome),
              _StatChip(label: '$_currentStreak day streak', icon: Icons.local_fire_department),
              _StatChip(label: '$unlockedCount badges', icon: Icons.emoji_events),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Learning journey progress', style: TextStyle(fontSize: 15, color: Colors.white70)),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: _learningJourneyProgress,
            backgroundColor: Colors.white.withValues(alpha: 0.25),
            color: Colors.white,
          ),
          const SizedBox(height: 8),
          Text('$_completedLessons of $_totalLessons lessons', style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: color.withValues(alpha: 0.15),
      side: BorderSide(color: color.withValues(alpha: 0.35)),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      backgroundColor: Colors.white.withValues(alpha: 0.2),
      labelStyle: const TextStyle(color: Colors.white),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  const _AchievementTile({required this.achievement});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    final isUnlocked = achievement.status == 'unlocked';
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isUnlocked ? Colors.amber.shade100 : Colors.grey.shade200,
          child: Text(achievement.icon, style: const TextStyle(fontSize: 22)),
        ),
        title: Text(achievement.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(achievement.description),
            const SizedBox(height: 4),
            Text('Progress: ${achievement.progress} • ${achievement.requirement}'),
            if (isUnlocked && achievement.unlockedDate != null)
              Text('Unlocked ${achievement.unlockedDate!.day}/${achievement.unlockedDate!.month}'),
          ],
        ),
        trailing: isUnlocked
            ? const Icon(Icons.emoji_events, color: Colors.amber)
            : const Icon(Icons.lock, color: Colors.grey),
      ),
    );
  }
}
