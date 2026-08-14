import 'package:flutter/material.dart';
import '../application/next_recommended_lesson_service.dart';
import '../domain/lesson.dart';

class NextRecommendedLessonCard extends StatefulWidget {
  const NextRecommendedLessonCard({
    super.key,
    required this.recommendation,
    required this.onContinue,
  });

  final NextRecommendedLessonRecommendation recommendation;
  final VoidCallback onContinue;

  @override
  State<NextRecommendedLessonCard> createState() => _NextRecommendedLessonCardState();
}

class _NextRecommendedLessonCardState extends State<NextRecommendedLessonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.16),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.recommendation.lesson;
    final progressValue = _progressValueFor(lesson);
    final reward = lesson?.reward ?? '15 XP • 1 star';
    final rewards = _parseRewards(reward);
    final reason = widget.recommendation.reason ?? 'A friendly lesson is ready.';

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: child,
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withValues(alpha: 0.18),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.26),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    lesson?.icon ?? '⭐',
                    style: const TextStyle(fontSize: 28),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _titleForRecommendation(widget.recommendation.kind),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lesson?.title ?? 'Daily practice',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (lesson != null) ...[
              Text(
                lesson.module,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _InfoChip(label: '${lesson.estimatedMinutes} min'),
                  const SizedBox(width: 8),
                  _InfoChip(label: '${rewards.xpReward} XP'),
                  const SizedBox(width: 8),
                  _InfoChip(label: '${rewards.starReward} ⭐'),
                ],
              ),
            ] else ...[
              const Text(
                'A short practice session to keep the streak warm.',
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
            const SizedBox(height: 16),
            Text(
              reason,
              style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            if (lesson != null) ...[
              Text(
                'Estimated time: ${lesson.estimatedMinutes} min • Reward: ${lesson.reward}',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ] else ...[
              const Text(
                'Estimated time: 8 min • Reward: 15 XP • 1 star',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progressValue,
                minHeight: 10,
                backgroundColor: Colors.white.withValues(alpha: 0.25),
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _subtitleForRecommendation(widget.recommendation.kind, lesson),
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
            const SizedBox(height: 18),
            AnimatedScale(
              scale: _pressed ? 0.97 : 1.0,
              duration: const Duration(milliseconds: 120),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    setState(() => _pressed = true);
                    await Future<void>.delayed(const Duration(milliseconds: 90));
                    if (!mounted) return;
                    setState(() => _pressed = false);
                    widget.onContinue();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Continue Learning',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _progressValueFor(Lesson? lesson) {
    if (lesson == null) {
      return 0.35;
    }

    switch (widget.recommendation.kind) {
      case RecommendationKind.resumeLesson:
        return 0.65;
      case RecommendationKind.nextLesson:
        return 0.4;
      case RecommendationKind.reviewLesson:
        return 0.75;
      case RecommendationKind.dailyPractice:
        return 0.3;
    }
  }

  String _titleForRecommendation(RecommendationKind kind) {
    switch (kind) {
      case RecommendationKind.resumeLesson:
        return 'Resume lesson';
      case RecommendationKind.nextLesson:
        return 'Next lesson';
      case RecommendationKind.reviewLesson:
        return 'Review time';
      case RecommendationKind.dailyPractice:
        return 'Daily practice';
    }
  }

  String _subtitleForRecommendation(RecommendationKind kind, Lesson? lesson) {
    if (lesson == null) {
      return 'A short practice is ready for you now.';
    }

    switch (kind) {
      case RecommendationKind.resumeLesson:
        return 'Pick up where you left off and keep the momentum going.';
      case RecommendationKind.nextLesson:
        return 'A new friendly lesson is ready for you.';
      case RecommendationKind.reviewLesson:
        return 'A little review can make your next lesson feel easier.';
      case RecommendationKind.dailyPractice:
        return 'A gentle practice session is ready for you.';
    }
  }

  _Rewards _parseRewards(String rewardText) {
    final xpMatch = RegExp(r'(\d+)\s*XP').firstMatch(rewardText);
    final starMatch = RegExp(r'(\d+)\s*star').firstMatch(rewardText);
    final xpReward = xpMatch?.group(1) ?? '10';
    final starReward = starMatch?.group(1) ?? '1';

    return _Rewards(xpReward: xpReward, starReward: starReward);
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
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
    );
  }
}

class _Rewards {
  const _Rewards({required this.xpReward, required this.starReward});

  final String xpReward;
  final String starReward;
}
