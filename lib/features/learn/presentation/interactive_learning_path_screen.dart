import 'package:flutter/material.dart';

import '../application/interactive_learning_path_service.dart';
import '../application/progress_use_case.dart';
import '../domain/learning_path_node.dart';
import '../domain/milestone_experience.dart';
import 'lesson_flow/lesson_play_screen.dart';

class InteractiveLearningPathScreen extends StatefulWidget {
  const InteractiveLearningPathScreen({
    super.key,
    this.onOpenMatra,
  });

  final Future<void> Function()? onOpenMatra;

  @override
  State<InteractiveLearningPathScreen> createState() => _InteractiveLearningPathScreenState();
}

class _InteractiveLearningPathScreenState extends State<InteractiveLearningPathScreen> {
  final InteractiveLearningPathService _service = InteractiveLearningPathService();
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  List<LearningPathNode> _nodes = const [];
  Set<String> _completedLessonIds = const {};

  int get _matraInsertIndex {
    final basicLearningEndIndex = _nodes.indexWhere(
      (node) => node.id == 'vocabulary-food',
    );
    return basicLearningEndIndex == -1 ? _nodes.length : basicLearningEndIndex + 1;
  }

  LearningPathNode get _matraNode => LearningPathNode(
    id: 'matra-overview',
    type: LearningPathNodeType.lesson,
    title: 'मात्रा / अक्षर जोड्ने Overview',
    description: 'व्यञ्जनमा मात्रा जोडेर नयाँ ध्वनि बनाऔँ।',
    icon: 'का',
    reward: 'Matra practice',
    estimatedMinutes: 10,
    status: _completedLessonIds.contains('vocabulary-food')
        ? LearningPathNodeStatus.current
        : LearningPathNodeStatus.locked,
    theme: 'river',
  );

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progressItems = await _progressUseCase.getAllProgress();
    if (!mounted) return;
    setState(() {
      _completedLessonIds = progressItems
          .where((item) => item.completed)
          .map((item) => item.lessonId)
          .toSet();
      _nodes = _service.buildPath(completedLessonIds: _completedLessonIds);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Learning Path'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Adventure Path', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Follow the path, unlock the next step, and celebrate your progress.'),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      _LegendChip(label: 'Completed', color: Colors.green),
                      _LegendChip(label: 'Current', color: Colors.deepPurple),
                      _LegendChip(label: 'Locked', color: Colors.grey),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                itemCount: _nodes.length + (widget.onOpenMatra == null ? 0 : 1),
                itemBuilder: (context, index) {
                  final matraInsertIndex = _matraInsertIndex;
                  final includesMatra = widget.onOpenMatra != null;
                  final isMatraNode = includesMatra && index == matraInsertIndex;
                  final node = isMatraNode
                      ? _matraNode
                      : _nodes[index - (includesMatra && index > matraInsertIndex ? 1 : 0)];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _PathNodeCard(
                      node: node,
                      onTap: () async {
                        if (node.status == LearningPathNodeStatus.locked) {
                          return;
                        }

                        if (isMatraNode) {
                          await widget.onOpenMatra!();
                          return;
                        }

                        if (node.lesson != null) {
                          await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => LessonPlayScreen(lessonId: node.lesson!.id),
                            ),
                          );
                          await _loadProgress();
                          return;
                        }

                        final experience = _service.buildMilestoneExperience(node);
                        await _showMilestoneExperience(context, experience);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showMilestoneExperience(BuildContext context, MilestoneExperience experience) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Row(
            children: [
              Text(experience.icon),
              const SizedBox(width: 8),
              Expanded(child: Text(experience.title)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(experience.prompt, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 12),
              const Text('Pick a fun answer:'),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: experience.options
                    .map(
                      (option) => Chip(
                        label: Text(option),
                        backgroundColor: Colors.deepPurple.shade50,
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              Text('Reward: ${experience.reward}', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Awesome!'),
            ),
          ],
        );
      },
    );
  }
}

class _PathNodeCard extends StatelessWidget {
  const _PathNodeCard({required this.node, required this.onTap});

  final LearningPathNode node;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final statusColor = _statusColor(node.status);
    final isEnabled = node.status != LearningPathNodeStatus.locked;

    return Semantics(
      button: true,
      label: '${node.title}. ${node.description}. ${_statusLabel(node.status)}',
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: isEnabled ? onTap : null,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: statusColor.withValues(alpha: 0.35)),
            boxShadow: [
              BoxShadow(
                color: statusColor.withValues(alpha: 0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(child: Text(node.icon, style: const TextStyle(fontSize: 24))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(node.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                        _StatusBadge(status: node.status),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(node.description, style: const TextStyle(color: Colors.black54)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _InfoChip(label: node.reward),
                        _InfoChip(label: '${node.estimatedMinutes} min'),
                        if (node.lesson != null)
                          _InfoChip(label: node.lesson!.level),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _statusColor(LearningPathNodeStatus status) {
    switch (status) {
      case LearningPathNodeStatus.completed:
        return Colors.green;
      case LearningPathNodeStatus.current:
        return Colors.deepPurple;
      case LearningPathNodeStatus.review:
        return Colors.orange;
      case LearningPathNodeStatus.bonus:
        return Colors.amber;
      case LearningPathNodeStatus.challenge:
        return Colors.teal;
      case LearningPathNodeStatus.unlocked:
        return Colors.blue;
      case LearningPathNodeStatus.locked:
        return Colors.grey;
    }
  }

  String _statusLabel(LearningPathNodeStatus status) {
    switch (status) {
      case LearningPathNodeStatus.completed:
        return 'Completed';
      case LearningPathNodeStatus.current:
        return 'Current';
      case LearningPathNodeStatus.unlocked:
        return 'Unlocked';
      case LearningPathNodeStatus.locked:
        return 'Locked';
      case LearningPathNodeStatus.review:
        return 'Review';
      case LearningPathNodeStatus.bonus:
        return 'Bonus';
      case LearningPathNodeStatus.challenge:
        return 'Challenge';
    }
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final LearningPathNodeStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _colorForStatus(status),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        _labelForStatus(status),
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
      ),
    );
  }

  Color _colorForStatus(LearningPathNodeStatus status) {
    switch (status) {
      case LearningPathNodeStatus.completed:
        return Colors.green;
      case LearningPathNodeStatus.current:
        return Colors.deepPurple;
      case LearningPathNodeStatus.unlocked:
        return Colors.blue;
      case LearningPathNodeStatus.locked:
        return Colors.grey;
      case LearningPathNodeStatus.review:
        return Colors.orange;
      case LearningPathNodeStatus.bonus:
        return Colors.amber;
      case LearningPathNodeStatus.challenge:
        return Colors.teal;
    }
  }

  String _labelForStatus(LearningPathNodeStatus status) {
    switch (status) {
      case LearningPathNodeStatus.completed:
        return 'Done';
      case LearningPathNodeStatus.current:
        return 'Now';
      case LearningPathNodeStatus.unlocked:
        return 'Next';
      case LearningPathNodeStatus.locked:
        return 'Locked';
      case LearningPathNodeStatus.review:
        return 'Review';
      case LearningPathNodeStatus.bonus:
        return 'Bonus';
      case LearningPathNodeStatus.challenge:
        return 'Challenge';
    }
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(Icons.circle, size: 12, color: color),
      label: Text(label),
      backgroundColor: color.withValues(alpha: 0.12),
    );
  }
}
