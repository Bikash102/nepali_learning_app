import 'package:flutter/material.dart';
import '../application/adaptive_profile_service.dart';
import '../domain/lesson.dart';
import '../domain/student_profile.dart';

class AdaptiveLearningDashboard extends StatefulWidget {
  const AdaptiveLearningDashboard({super.key, required this.lessons});

  final List<Lesson> lessons;

  @override
  State<AdaptiveLearningDashboard> createState() => _AdaptiveLearningDashboardState();
}

class _AdaptiveLearningDashboardState extends State<AdaptiveLearningDashboard> {
  late final AdaptiveProfileService _service;
  StudentProfile? _profile;
  String _recommendationTarget = 'vowels';

  @override
  void initState() {
    super.initState();
    _service = AdaptiveProfileService();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await _service.buildProfile(lessons: widget.lessons);
    if (!mounted) return;
    setState(() {
      _profile = profile;
      final hint = _service.recommendNextLesson(profile, widget.lessons);
      _recommendationTarget = hint.target;
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = _profile;
    if (profile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final reviewQueue = _service.buildReviewQueue(profile);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SectionCard(
          title: 'Learning profile',
          children: [
            _InfoRow(label: 'Current level', value: profile.currentLevel),
            _InfoRow(label: 'Completed lessons', value: '${profile.completedLessons.length}'),
            _InfoRow(label: 'Mastered letters', value: profile.masteredLetters.join(', ')),
            _InfoRow(label: 'Difficult letters', value: profile.difficultLetters.isEmpty ? 'None yet' : profile.difficultLetters.join(', ')),
          ],
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: 'Next recommendation',
          children: [
            Text('Recommended next: $_recommendationTarget'),
            const SizedBox(height: 8),
            Text(_service.recommendNextLesson(profile, widget.lessons).reason),
          ],
        ),
        const SizedBox(height: 12),
        _SectionCard(
          title: 'Review queue',
          children: reviewQueue.map((item) => ListTile(contentPadding: EdgeInsets.zero, title: Text(item.reason), subtitle: Text(item.kind))).toList(),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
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
