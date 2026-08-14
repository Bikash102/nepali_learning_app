enum AccountTier { free, premium, family, teacher, school }

class SubscriptionAccess {
  const SubscriptionAccess({
    required this.tier,
    required this.canAccessBasicLessons,
    required this.canAccessPremiumLessons,
    required this.canUseAiCoach,
    required this.canAccessOfflinePacks,
    required this.canUseFamilyTools,
    required this.canUseTeacherTools,
  });

  final AccountTier tier;
  final bool canAccessBasicLessons;
  final bool canAccessPremiumLessons;
  final bool canUseAiCoach;
  final bool canAccessOfflinePacks;
  final bool canUseFamilyTools;
  final bool canUseTeacherTools;
}

class SubscriptionPlan {
  const SubscriptionPlan({
    required this.tier,
    required this.name,
    required this.description,
    required this.priceHint,
    required this.features,
  });

  final AccountTier tier;
  final String name;
  final String description;
  final String priceHint;
  final List<String> features;
}

class SubscriptionService {
  const SubscriptionService();

  SubscriptionAccess resolveAccess(AccountTier tier) {
    switch (tier) {
      case AccountTier.free:
        return const SubscriptionAccess(
          tier: AccountTier.free,
          canAccessBasicLessons: true,
          canAccessPremiumLessons: false,
          canUseAiCoach: false,
          canAccessOfflinePacks: false,
          canUseFamilyTools: false,
          canUseTeacherTools: false,
        );
      case AccountTier.premium:
        return const SubscriptionAccess(
          tier: AccountTier.premium,
          canAccessBasicLessons: true,
          canAccessPremiumLessons: true,
          canUseAiCoach: true,
          canAccessOfflinePacks: true,
          canUseFamilyTools: false,
          canUseTeacherTools: false,
        );
      case AccountTier.family:
        return const SubscriptionAccess(
          tier: AccountTier.family,
          canAccessBasicLessons: true,
          canAccessPremiumLessons: true,
          canUseAiCoach: true,
          canAccessOfflinePacks: true,
          canUseFamilyTools: true,
          canUseTeacherTools: false,
        );
      case AccountTier.teacher:
        return const SubscriptionAccess(
          tier: AccountTier.teacher,
          canAccessBasicLessons: true,
          canAccessPremiumLessons: true,
          canUseAiCoach: true,
          canAccessOfflinePacks: true,
          canUseFamilyTools: true,
          canUseTeacherTools: true,
        );
      case AccountTier.school:
        return const SubscriptionAccess(
          tier: AccountTier.school,
          canAccessBasicLessons: true,
          canAccessPremiumLessons: true,
          canUseAiCoach: true,
          canAccessOfflinePacks: true,
          canUseFamilyTools: true,
          canUseTeacherTools: true,
        );
    }
  }

  List<SubscriptionPlan> availablePlans() {
    return const [
      SubscriptionPlan(
        tier: AccountTier.free,
        name: 'Free Learning',
        description: 'A safe, accessible foundation for every child.',
        priceHint: 'Free',
        features: ['Basic alphabet', 'Basic words', 'Starter lessons', 'Cultural introduction', 'Basic games'],
      ),
      SubscriptionPlan(
        tier: AccountTier.premium,
        name: 'Premium Learner',
        description: 'Optional growth for deeper practice and AI support.',
        priceHint: 'Coming soon',
        features: ['Advanced courses', 'AI speaking coach', 'Personalized learning', 'Offline packs'],
      ),
      SubscriptionPlan(
        tier: AccountTier.family,
        name: 'Family Plan',
        description: 'Support multiple children with progress and family tools.',
        priceHint: 'Coming soon',
        features: ['Multiple children', 'Parent dashboard', 'Progress reports', 'Family challenges'],
      ),
      SubscriptionPlan(
        tier: AccountTier.teacher,
        name: 'Teacher Plan',
        description: 'Classroom tools and curriculum support for educators.',
        priceHint: 'Coming soon',
        features: ['Teacher accounts', 'Classroom management', 'School resources', 'Curriculum packages'],
      ),
      SubscriptionPlan(
        tier: AccountTier.school,
        name: 'School Plan',
        description: 'Institutional access for learning programs and classrooms.',
        priceHint: 'Contact us',
        features: ['School licenses', 'Admin reporting', 'Bulk curriculum access', 'Support'],
      ),
    ];
  }
}
