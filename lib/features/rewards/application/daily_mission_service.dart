import '../../../core/analytics/analytics_service.dart';
import '../../../core/beta/beta_config.dart';
import '../../learn/application/progress_use_case.dart';
import '../../learn/data/content_repository.dart';
import 'achievement_service.dart';
import '../data/daily_mission_repository.dart';
import '../domain/daily_mission.dart';

class DailyMissionService {
  DailyMissionService({
    DailyMissionRepository? repository,
    ProgressUseCase? progressUseCase,
    AchievementService? achievementService,
  }) : _repository = repository ?? DailyMissionRepository(),
       _progressUseCase = progressUseCase ?? ProgressUseCase(),
       _achievementService = achievementService ??
           AchievementService(progressUseCase: progressUseCase);

  final DailyMissionRepository _repository;
  final ProgressUseCase _progressUseCase;
  final AchievementService _achievementService;
  final AnalyticsService _analyticsService = AnalyticsService(
    consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
    betaConfig: const BetaConfig(verboseLogging: true),
  );

  Future<List<DailyMission>> getTodayMissions() async {
    final existing = await _repository.getMissions();
    final now = DateTime.now();
    final active = existing.where((mission) => !mission.expiresAt.isBefore(now)).toList();

    if (active.isNotEmpty) {
      return active;
    }

    final progressItems = await _progressUseCase.getAllProgress();
    final completedLessonIds = progressItems
        .where((item) => item.completed)
        .map((item) => item.lessonId)
        .toSet();
    final repository = ContentRepository();
    final totalLessons = repository.getAllLessons().length;

    final missions = _buildDailyMissions(
      completedLessonIds: completedLessonIds,
      totalLessons: totalLessons,
      expiresAt: _endOfToday(now),
    );

    await _repository.saveMissions(missions);
    return missions;
  }

  DateTime _endOfToday(DateTime now) {
    return DateTime(now.year, now.month, now.day, 23, 59, 59);
  }

  List<DailyMission> _buildDailyMissions({
    required Set<String> completedLessonIds,
    required int totalLessons,
    required DateTime expiresAt,
  }) {
    final completedCount = completedLessonIds.length;
    final completedXp = completedCount * 10;
    final missions = <DailyMission>[
      DailyMission(
        id: 'mission-lesson',
        title: 'Complete 1 lesson',
        description: 'Finish one friendly lesson today.',
        icon: '📘',
        progress: completedCount,
        target: 1,
        reward: '+15 XP',
        completed: completedCount > 0,
        expiresAt: expiresAt,
        type: DailyMissionType.lessonCompletion,
      ),
      DailyMission(
        id: 'mission-xp',
        title: 'Earn 20 XP',
        description: 'Keep the streak glowing with a little practice.',
        icon: '✨',
        progress: completedXp,
        target: 20,
        reward: '+1 Star',
        completed: completedXp >= 20,
        expiresAt: expiresAt,
        type: DailyMissionType.xpEarned,
      ),
      DailyMission(
        id: 'mission-quiz',
        title: 'Finish today\'s quiz',
        description: 'Try one quick quiz and celebrate learning.',
        icon: '🧠',
        progress: completedCount > 0 ? 1 : 0,
        target: 1,
        reward: '+10 XP',
        completed: completedCount > 0,
        expiresAt: expiresAt,
        type: DailyMissionType.quizCompleted,
      ),
      DailyMission(
        id: 'mission-review',
        title: 'Review yesterday\'s lesson',
        description: 'Take a quick look back to make it stick.',
        icon: '🔁',
        progress: completedCount > 1 ? 1 : 0,
        target: 1,
        reward: '+5 XP',
        completed: completedCount > 1,
        expiresAt: expiresAt,
        type: DailyMissionType.reviewLesson,
      ),
    ];

    return missions
        .where((mission) => mission.progress < totalLessons || mission.target <= 1)
        .toList();
  }

  Future<void> completeMission(String missionId) async {
    final missions = await _repository.getMissions();
    final updated = missions.map((mission) {
      if (mission.id == missionId) {
        return DailyMission(
          id: mission.id,
          title: mission.title,
          description: mission.description,
          icon: mission.icon,
          progress: mission.target,
          target: mission.target,
          reward: mission.reward,
          completed: true,
          expiresAt: mission.expiresAt,
          type: mission.type,
        );
      }
      return mission;
    }).toList();

    await _repository.saveMissions(updated);
    await _achievementService.refreshFromProgress();
    await _analyticsService.trackEvent('MissionCompleted', properties: {'missionId': missionId});
  }

  Future<void> updateProgressFromLearning() async {
    await _repository.saveMissions(await getTodayMissions());
    await _achievementService.refreshFromProgress();
  }
}
