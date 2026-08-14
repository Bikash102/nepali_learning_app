import 'package:flutter/material.dart';
import '../data/education_platform_repository.dart';

class TeacherDashboardScreen extends StatelessWidget {
  const TeacherDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = EducationPlatformRepository();
    final classrooms = repository.getClassrooms();
    final students = repository.getStudents();
    final assignments = repository.getAssignments();
    final reports = repository.getReports();

    final classProgress = reports.isEmpty ? 0.0 : reports.first.lessonCompletionRate;
    final averageScore = reports.isEmpty ? 0.0 : reports.first.accuracyRate;

    return Scaffold(
      appBar: AppBar(title: const Text('Teacher Dashboard')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Class progress', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(value: classProgress.clamp(0.0, 1.0)),
                      const SizedBox(height: 8),
                      Text('Average completion: ${(classProgress * 100).toStringAsFixed(0)}%'),
                      Text('Average accuracy: ${(averageScore * 100).toStringAsFixed(0)}%'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Classroom overview',
                children: [
                  _InfoRow(label: 'Classrooms', value: classrooms.length.toString()),
                  _InfoRow(label: 'Students', value: students.length.toString()),
                  _InfoRow(label: 'Assignments', value: assignments.length.toString()),
                  _InfoRow(label: 'Reports', value: reports.length.toString()),
                ],
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Students needing support',
                children: students.map((student) => ListTile(contentPadding: EdgeInsets.zero, title: Text(student.name), subtitle: Text(student.currentGoals.join(' • ')))).toList(),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Curriculum assignments',
                children: const [
                  Text('Alphabet lessons'),
                  Text('Vocabulary lessons'),
                  Text('Stories'),
                  Text('Culture lessons'),
                  Text('Speaking practice'),
                ],
              ),
            ],
          ),
        ),
      ),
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
            const SizedBox(height: 8),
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
