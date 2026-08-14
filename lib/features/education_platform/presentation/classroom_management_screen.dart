import 'package:flutter/material.dart';
import '../data/education_platform_repository.dart';

class ClassroomManagementScreen extends StatelessWidget {
  const ClassroomManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = EducationPlatformRepository();
    final classrooms = repository.getClassrooms();
    final students = repository.getStudents();
    final assignments = repository.getAssignments();

    return Scaffold(
      appBar: AppBar(title: const Text('Classroom Management')),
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
                      const Text('Classroom', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(classrooms.first.name),
                      Text('Grade level: ${students.first.gradeLevel}'),
                      Text('Assigned curriculum: ${classrooms.first.courseId ?? 'Nepali Foundations'}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Student management',
                children: students.map((student) => ListTile(contentPadding: EdgeInsets.zero, title: Text(student.name), subtitle: Text('Goals: ${student.currentGoals.join(', ')}'))).toList(),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Curriculum assignments',
                children: assignments.map((assignment) => ListTile(contentPadding: EdgeInsets.zero, title: Text(assignment.title), subtitle: Text('Required lessons: ${assignment.requiredLessons.join(', ')}'))).toList(),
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
