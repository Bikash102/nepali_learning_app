import 'package:flutter/material.dart';

class ParentDashboardScreen extends StatelessWidget {
  const ParentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parent Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Child profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Learning level: Beginner'),
          Text('Completed lessons: 3'),
          Text('Vocabulary learned: 15 words'),
          Text('Reading progress: 72%'),
          Text('Speaking progress: 64%'),
          Text('Achievements: 4 stars'),
        ],
      ),
    );
  }
}
