import '../../../core/analytics/analytics_service.dart';
import '../../../core/beta/beta_config.dart';
import '../../learn/application/progress_use_case.dart';
import '../data/streak_repository.dart';
import '../domain/learning_streak.dart';

class StreakService {
  StreakService({
    StreakRepository? repository,
    ProgressUseCase? progressUseCase,
  }) : _repository = repository ?? StreakRepository(),
       _progressUseCase = progressUseCase ?? ProgressUseCase();

  final StreakRepository _repository;
  final ProgressUseCase _progressUseCase;
  final AnalyticsService _analyticsService = AnalyticsService(
    consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
    betaConfig: const BetaConfig(verboseLogging: true),
  );

  Future<LearningStreak> getCurrentStreak() async {
    final existing = await _repository.getStreak();
    if (existing != null) {
      return existing;
    }

    return const LearningStreak(
      currentStreak: 0,
      longestStreak: 0,
      lastLearningDate: null,
      totalLearningDays: 0,
      streakStatus: 'Start your first learning day!',
    );
  }

  Future<LearningStreak> recordLearningActivity() async {
    final today = DateTime.now();
    final streak = await getCurrentStreak();
    final lastDate = streak.lastLearningDate;

    int currentStreak = streak.currentStreak;
    if (lastDate == null) {
      currentStreak = 1;
    } else {
      final lastDay = DateTime(lastDate.year, lastDate.month, lastDate.day);
      final todayDay = DateTime(today.year, today.month, today.day);
      final difference = todayDay.difference(lastDay).inDays;
      if (difference <= 0) {
        currentStreak += 1;
      } else if (difference == 1) {
        currentStreak += 1;
      } else if (difference > 1) {
        currentStreak = 1;
      }
    }

    final longestStreak = currentStreak > streak.longestStreak
        ? currentStreak
        : streak.longestStreak;
    final updated = LearningStreak(
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      lastLearningDate: today,
      totalLearningDays: streak.totalLearningDays + 1,
      streakStatus: _statusMessage(currentStreak),
    );
    await _repository.saveStreak(updated);
    await _analyticsService.trackEvent('StreakExtended', properties: {'streak': currentStreak});
    return updated;
  }

  Future<LearningStreak> syncFromProgress() async {
    final progressItems = await _progressUseCase.getAllProgress();
    final completedItems = progressItems.where((item) => item.completed).toList();
    if (completedItems.isEmpty) {
      return await getCurrentStreak();
    }

    final latest = completedItems.reduce((a, b) {
      final left = a.lastUpdatedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final right = b.lastUpdatedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return left.isAfter(right) ? a : b;
    });

    final today = DateTime.now();
    final lastUpdated = latest.lastUpdatedAt ?? today;
    final lastDay = DateTime(lastUpdated.year, lastUpdated.month, lastUpdated.day);
    final todayDay = DateTime(today.year, today.month, today.day);
    final difference = todayDay.difference(lastDay).inDays;

    final streak = await getCurrentStreak();
    if (difference > 0) {
      return LearningStreak(
        currentStreak: difference == 1 ? streak.currentStreak + 1 : 1,
        longestStreak: streak.longestStreak,
        lastLearningDate: today,
        totalLearningDays: streak.totalLearningDays + 1,
        streakStatus: _statusMessage(difference == 1 ? streak.currentStreak + 1 : 1),
      );
    }

    return streak;
  }

  String _statusMessage(int currentStreak) {
    if (currentStreak >= 30) {
      return 'Nepali Champion!';
    }
    if (currentStreak >= 7) {
      return 'Silver learner badge unlocked!';
    }
    if (currentStreak >= 3) {
      return 'Bronze learner badge unlocked!';
    }
    return 'Great job!';
  }

  String milestoneLabel(int currentStreak) {
    if (currentStreak >= 30) {
      return 'Nepali Champion badge';
    }
    if (currentStreak >= 7) {
      return 'Silver learner badge';
    }
    if (currentStreak >= 3) {
      return 'Bronze learner badge';
    }
    return 'Next milestone: 3 days';
  }
}
