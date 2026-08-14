import 'package:flutter/material.dart';
import '../data/education_platform_repository.dart';
import '../domain/education_platform_models.dart';

class EducationPlatformScreen extends StatelessWidget {
  const EducationPlatformScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = EducationPlatformRepository();
    final roles = repository.getRoleDefinitions();
    final schools = repository.getSchools();
    final classrooms = repository.getClassrooms();
    final assignments = repository.getAssignments();
    final reports = repository.getReports();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Education Platform Architecture'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reusable classroom platform foundation',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('The child experience remains intact while the platform now supports schools, teachers, parents, and future dashboards.'),
              const SizedBox(height: 20),
              _SectionCard(
                title: 'Role structure',
                children: roles.map((role) => _RoleTile(role: role)).toList(),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'School and classroom model',
                children: [
                  _InfoRow(label: 'Schools', value: schools.length.toString()),
                  _InfoRow(label: 'Classrooms', value: classrooms.length.toString()),
                  _InfoRow(label: 'Assignments', value: assignments.length.toString()),
                  _InfoRow(label: 'Reports', value: reports.length.toString()),
                ],
              ),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Prepared extension points',
                children: const [
                  Text('• Teacher portal'),
                  Text('• Web dashboard'),
                  Text('• Parent notifications'),
                  Text('• Offline sync for assignments and reports'),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/teacher-dashboard'),
                    child: const Text('Open teacher dashboard'),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/classroom-management'),
                    child: const Text('Open classroom management'),
                  ),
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

class _RoleTile extends StatelessWidget {
  const _RoleTile({required this.role});

  final RoleDefinition role;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(role.displayName, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(role.permissions.join(' • ')),
        ],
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
