import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/education_platform/application/subscription_service.dart';

void main() {
  test('keeps free access available and unlocks premium capabilities only when appropriate', () {
    const service = SubscriptionService();

    final free = service.resolveAccess(AccountTier.free);
    final premium = service.resolveAccess(AccountTier.premium);

    expect(free.canAccessBasicLessons, isTrue);
    expect(free.canAccessPremiumLessons, isFalse);
    expect(premium.canUseAiCoach, isTrue);
    expect(service.availablePlans().length, 5);
  });
}
