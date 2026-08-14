import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/progress_use_case.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nepali_learning_app/features/learn/data/progress_repository.dart';
import 'package:nepali_learning_app/features/rewards/application/daily_mission_service.dart';
import 'package:nepali_learning_app/features/rewards/data/daily_mission_repository.dart';
import 'package:nepali_learning_app/features/rewards/domain/daily_mission.dart';

class _InMemoryMissionRepository extends DailyMissionRepository {
  final List<DailyMission> _missions = <DailyMission>[];

  @override
  Future<List<DailyMission>> getMissions() async => List<DailyMission>.from(_missions);

  @override
  Future<void> saveMissions(List<DailyMission> missions) async {
    _missions
      ..clear()
      ..addAll(missions);
  }

  @override
  Future<void> clearMissions() async {
    _missions.clear();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  test('generates daily missions from existing progress', () async {
    final repository = _InMemoryMissionRepository();
    final progressUseCase = ProgressUseCase(repository: InMemoryProgressRepository());
    final service = DailyMissionService(
      repository: repository,
      progressUseCase: progressUseCase,
    );

    final missions = await service.getTodayMissions();

    expect(missions, isNotEmpty);
    expect(missions.first.title, contains('lesson'));
  });

  test('marks a mission as completed', () async {
    final repository = _InMemoryMissionRepository();
    final progressUseCase = ProgressUseCase(repository: InMemoryProgressRepository());
    final service = DailyMissionService(
      repository: repository,
      progressUseCase: progressUseCase,
    );
    final missions = await service.getTodayMissions();
    final mission = missions.first;

    await service.completeMission(mission.id);
    final refreshed = await service.getTodayMissions();

    expect(refreshed.any((item) => item.id == mission.id && item.completed), isTrue);
  });

  test('can reset missions after clearing repository', () async {
    final repository = _InMemoryMissionRepository();
    final progressUseCase = ProgressUseCase(repository: InMemoryProgressRepository());
    final service = DailyMissionService(
      repository: repository,
      progressUseCase: progressUseCase,
    );

    final missions = await service.getTodayMissions();
    expect(missions, isNotEmpty);

    await repository.clearMissions();
    final resetMissions = await repository.getMissions();
    expect(resetMissions, isEmpty);
  });
}
