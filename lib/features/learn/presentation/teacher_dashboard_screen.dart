import 'package:flutter/material.dart';

class TeacherDashboardScreen extends StatelessWidget {
  const TeacherDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teacher Portal')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Classroom overview', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Create classroom'),
          Text('Add students'),
          Text('Assign lessons'),
          Text('Review progress'),
          Text('Provide feedback'),
        ],
      ),
    );
  }
}
