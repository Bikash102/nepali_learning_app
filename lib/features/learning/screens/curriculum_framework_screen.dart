import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../services/curriculum_service.dart';

class CurriculumFrameworkScreen extends StatelessWidget {
  const CurriculumFrameworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final curriculum = CurriculumService().getAllCurriculum();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Curriculum framework'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(AppSpacing.xl),
          itemCount: curriculum.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, index) {
            final item = curriculum[index];
            return Card(
              child: ListTile(
                title: Text(item.title),
                subtitle: Text('${item.ageGroup} • ${item.proficiencyLevel} • ${item.domain}'),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            );
          },
        ),
      ),
    );
  }
}
