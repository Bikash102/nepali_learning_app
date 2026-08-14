import 'package:flutter/material.dart';
import '../application/daily_mission_service.dart';
import '../domain/daily_mission.dart';

class DailyMissionCard extends StatefulWidget {
  const DailyMissionCard({super.key});

  @override
  State<DailyMissionCard> createState() => _DailyMissionCardState();
}

class _DailyMissionCardState extends State<DailyMissionCard> {
  final DailyMissionService _service = DailyMissionService();
  List<DailyMission> _missions = const [];

  @override
  void initState() {
    super.initState();
    _loadMissions();
  }

  Future<void> _loadMissions() async {
    final missions = await _service.getTodayMissions();
    if (!mounted) return;
    setState(() {
      _missions = missions;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_missions.isEmpty) {
      return const SizedBox.shrink();
    }

    final mission = _missions.first;
    final progressValue = (mission.progress / mission.target).clamp(0.0, 1.0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.teal.shade50,
        border: Border.all(color: Colors.teal.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(mission.icon, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Daily mission',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.teal),
                    ),
                    Text(
                      mission.title,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(mission.description, style: const TextStyle(fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progressValue,
              minHeight: 8,
              backgroundColor: Colors.teal.shade100,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('${mission.progress}/${mission.target}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              Text('Reward: ${mission.reward}', style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: mission.completed ? null : () async {
                await _service.completeMission(mission.id);
                await _loadMissions();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(mission.completed ? 'Completed' : 'Claim mission'),
            ),
          ),
        ],
      ),
    );
  }
}
