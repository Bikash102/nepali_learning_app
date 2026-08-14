import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nepali_learning_app/features/rewards/application/daily_challenge_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  group('Daily challenge flow', () {
    test('returns a child-friendly challenge and stores completion', () async {
      final service = DailyChallengeService();
      final challenge = await service.getTodayChallenge();

      expect(challenge, isNotNull);
      expect(challenge!.xpReward, greaterThan(0));

      await service.completeChallenge(challenge.id);

      final progress = await service.getProgress();
      expect(progress.completedChallengeIds, contains(challenge.id));
      expect(progress.streak, greaterThan(0));
    });
  });
}
