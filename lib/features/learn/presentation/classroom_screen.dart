import 'package:flutter/material.dart';

class ClassroomScreen extends StatelessWidget {
  const ClassroomScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Classroom')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Class groups', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Learning assignments'),
          Text('Progress dashboard'),
          Text('Achievement tracking'),
        ],
      ),
    );
  }
}
