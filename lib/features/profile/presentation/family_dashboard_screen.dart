import 'package:flutter/material.dart';
import '../application/family_learning_service.dart';
import '../data/family_profile_repository.dart';
import '../domain/family_learning_summary.dart';
import '../domain/family_profile.dart';

class FamilyDashboardScreen extends StatefulWidget {
  const FamilyDashboardScreen({super.key});

  @override
  State<FamilyDashboardScreen> createState() => _FamilyDashboardScreenState();
}

class _FamilyDashboardScreenState extends State<FamilyDashboardScreen> {
  final FamilyProfileRepository _profileRepository = FamilyProfileRepository();
  final FamilyLearningService _learningService = FamilyLearningService();

  FamilyProfile? _profile;
  FamilyLearningSummary? _summary;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final profile = await _profileRepository.getProfile();
    final summary = await _learningService.buildSummary();
    if (!mounted) return;
    setState(() {
      _profile = profile;
      _summary = summary;
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = _profile;
    final summary = _summary;

    return Scaffold(
      appBar: AppBar(title: const Text('Family Learning')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeaderCard(profile: profile),
              const SizedBox(height: 16),
              if (summary != null) _SummaryCard(summary: summary),
              const SizedBox(height: 16),
              _EncouragementCard(),
              const SizedBox(height: 16),
              _ActivityCard(),
              const SizedBox(height: 16),
              _CultureCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.profile});

  final FamilyProfile? profile;

  @override
  Widget build(BuildContext context) {
    final name = profile?.childName ?? 'Child';
    final parentName = profile?.parentName ?? 'Parent';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome, $parentName', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('$name is learning Nepali with your family.').
                copyWith(fontSize: 16),
            const SizedBox(height: 8),
            Text('Parent role: ${profile?.role ?? 'supporter'}'),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.summary});

  final FamilyLearningSummary summary;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Weekly learning report', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('This week:\n✓ Learned ${summary.weeklyWordsLearned} Nepali words\n✓ Completed ${summary.weeklyLessonsCompleted} lessons\n✓ Practiced pronunciation ${summary.pronunciationPractices} times\n✓ Earned ${summary.xpEarned} XP'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _Chip(label: 'Level ${summary.currentLevel.split(' ').last}'),
                _Chip(label: '${summary.achievementsUnlocked} achievements'),
                _Chip(label: '${summary.storiesCompleted} stories'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EncouragementCard extends StatelessWidget {
  const _EncouragementCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Parent encouragement', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Try one small step together today:'),
            const SizedBox(height: 8),
            const Text('• Practice together for 5 minutes\n• Ask your child a new Nepali word\n• Read a story together\n• Listen to pronunciation together'),
          ],
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Family learning mode', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Prepare for parent + child activities like family vocabulary games, story reading, culture quizzes, and festival learning.'),
          ],
        ),
      ),
    );
  }
}

class _CultureCard extends StatelessWidget {
  const _CultureCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Culture connection', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Learn Nepali with your family through festivals, traditional foods, family relationships, stories, and songs.').
                copyWith(color: Colors.deepPurple),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(label));
  }
}

extension on Text {
  Text copyWith({double? fontSize, Color? color}) {
    return Text(data ?? '', style: TextStyle(fontSize: fontSize, color: color));
  }
}
