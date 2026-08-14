import 'package:flutter/material.dart';
import '../application/daily_challenge_service.dart';
import '../domain/daily_challenge.dart';

class DailyChallengeCard extends StatefulWidget {
  const DailyChallengeCard({super.key});

  @override
  State<DailyChallengeCard> createState() => _DailyChallengeCardState();
}

class _DailyChallengeCardState extends State<DailyChallengeCard> {
  final DailyChallengeService _service = DailyChallengeService();
  DailyChallenge? _challenge;
  int _streak = 0;

  @override
  void initState() {
    super.initState();
    _loadChallenge();
  }

  Future<void> _loadChallenge() async {
    final challenge = await _service.getTodayChallenge();
    final progress = await _service.getProgress();
    if (!mounted) return;
    setState(() {
      _challenge = challenge;
      _streak = progress.streak;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_challenge == null) {
      return const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('Loading your daily challenge...')));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(_challenge!.icon, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 8),
                const Text('Daily challenge', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Text(_challenge!.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(_challenge!.description),
            const SizedBox(height: 12),
            Text('Streak: $_streak days', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                await _service.completeChallenge(_challenge!.id);
                await _loadChallenge();
              },
              child: Text('Complete +${_challenge!.xpReward} XP'),
            ),
          ],
        ),
      ),
    );
  }
}
