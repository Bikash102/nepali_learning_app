import 'package:flutter/material.dart';

import '../../learn/application/progress_use_case.dart';
import '../../learn/data/content_repository.dart';
import '../../rewards/application/achievement_service.dart';
import '../../rewards/application/streak_service.dart';
import '../../rewards/domain/achievement.dart';
import '../data/family_profile_repository.dart';
import '../data/profile_repository.dart';
import '../domain/family_profile.dart';

class ParentDashboardScreen extends StatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  State<ParentDashboardScreen> createState() => _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends State<ParentDashboardScreen> {
  final ProfileRepository _profileRepository = ProfileRepository();
  final FamilyProfileRepository _familyProfileRepository = FamilyProfileRepository();
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  final ContentRepository _contentRepository = ContentRepository();
  final AchievementService _achievementService = AchievementService();
  final StreakService _streakService = StreakService();

  String _childName = 'Child';
  int _lessonsCompleted = 0;
  int _totalLessons = 0;
  int _xpEarned = 0;
  int _currentStreak = 0;
  int _achievementsUnlocked = 0;
  List<Achievement> _achievements = const [];
  String _currentModule = 'स्वर';
  String _nextLesson = 'Continue learning';
  FamilyProfile? _familyProfile;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    final profile = await _profileRepository.getProfile();
    final familyProfile = await _familyProfileRepository.getProfile();
    final progressItems = await _progressUseCase.getAllProgress();
    final completedCount = progressItems.where((item) => item.completed).length;
    final totalLessons = _contentRepository.getAllLessons().length;
    final achievements = await _achievementService.refreshFromProgress();
    final streak = await _streakService.getCurrentStreak();

    if (!mounted) return;
    setState(() {
      _childName = profile ?? 'Child';
      _familyProfile = familyProfile;
      _lessonsCompleted = completedCount;
      _totalLessons = totalLessons;
      _xpEarned = completedCount * 10;
      _currentStreak = streak.currentStreak;
      _achievementsUnlocked = achievements.where((item) => item.status == 'unlocked').length;
      _achievements = achievements;
      _currentModule = completedCount >= 3 ? 'संख्याहरू' : 'स्वर';
      _nextLesson = completedCount >= 3 ? 'Practice numbers' : 'Continue with vowels';
    });
  }

  @override
  Widget build(BuildContext context) {
    final progressValue = _totalLessons == 0 ? 0.0 : (_lessonsCompleted / _totalLessons).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parent Dashboard'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildSummaryCard(progressValue),
              const SizedBox(height: 16),
              _buildFamilySetupCard(),
              const SizedBox(height: 16),
              _buildWeeklySummaryCard(),
              const SizedBox(height: 16),
              _buildJourneyCard(),
              const SizedBox(height: 16),
              _buildMotivationCard(),
              const SizedBox(height: 16),
              _buildRecentActivitiesCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome, parent of $_childName', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Here is a simple overview of your child\'s learning progress.'),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(double progressValue) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Child overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: progressValue),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _StatChip(label: 'Level 1', icon: Icons.school),
                _StatChip(label: '$_lessonsCompleted lessons', icon: Icons.menu_book),
                _StatChip(label: '$_xpEarned XP', icon: Icons.star),
                _StatChip(label: '$_currentStreak day streak', icon: Icons.local_fire_department),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeeklySummaryCard() {
    final wordsLearned = _lessonsCompleted > 0 ? _lessonsCompleted * 3 : 0;
    final practiceDays = _currentStreak > 0 ? _currentStreak : 1;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('This week', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Great job! Your child learned $wordsLearned new Nepali words this week.'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _StatChip(label: 'Lessons: $_lessonsCompleted', icon: Icons.book),
                _StatChip(label: 'Words: $wordsLearned', icon: Icons.language),
                _StatChip(label: 'Practice days: $practiceDays', icon: Icons.calendar_today),
                _StatChip(label: 'New achievements: $_achievementsUnlocked', icon: Icons.emoji_events),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildJourneyCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Learning journey', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _InfoRow(label: 'Completed modules', value: _lessonsCompleted >= 3 ? '1 complete' : '0 complete'),
            _InfoRow(label: 'Current module', value: _currentModule),
            _InfoRow(label: 'Next recommended lesson', value: _nextLesson),
          ],
        ),
      ),
    );
  }

  Widget _buildFamilySetupCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Family setup', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(_familyProfile == null ? 'Set up a parent profile to support your child’s learning.' : 'Family profile ready for shared learning.'),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () async {
                final profile = FamilyProfile(
                  id: 'family-1',
                  parentName: 'Parent',
                  childName: _childName,
                  childLevel: 'Level 1',
                  role: 'supporter',
                  createdAt: DateTime.now(),
                  showPrivateInsights: true,
                  allowPracticeReminders: true,
                );
                await _familyProfileRepository.saveProfile(profile);
                if (!mounted) return;
                setState(() {
                  _familyProfile = profile;
                });
              },
              icon: const Icon(Icons.family_restroom),
              label: const Text('Create family profile'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMotivationCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Parent suggestions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const _SuggestionTile(text: 'Practice together for 5 minutes.'),
            const _SuggestionTile(text: 'Review yesterday\'s words.'),
            const _SuggestionTile(text: 'Ask your child what they learned.'),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivitiesCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recent activities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            if (_achievements.isEmpty)
              const Text('No recent activities yet. Keep learning!')
            else
              ..._achievements.take(3).map(
                (achievement) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Text(achievement.icon),
                  title: Text(achievement.title),
                  subtitle: Text(achievement.description),
                ),
              ),
          ],
        ),
      ),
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
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  const _SuggestionTile({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: Colors.deepPurple),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
