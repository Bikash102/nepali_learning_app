import 'package:flutter/material.dart';
import 'core/analytics/analytics_service.dart';
import 'core/analytics/performance_monitor.dart';
import 'core/beta/beta_config.dart';
import 'core/design_system/design_system.dart';
import 'features/conversation/presentation/conversation_screen.dart';
import 'features/design_system/presentation/design_system_preview_screen.dart';
import 'features/content_ai/presentation/content_ai_screen.dart';
import 'features/content_ai/presentation/ai_tutor_screen.dart';
import 'features/content_ai/presentation/lesson_integrated_tutor_screen.dart';
import 'features/education_platform/presentation/education_platform_screen.dart';
import 'features/education_platform/presentation/teacher_dashboard_screen.dart';
import 'features/education_platform/presentation/classroom_management_screen.dart';
import 'features/learn/presentation/interactive_learning_path_screen.dart';
import 'features/learn/presentation/nepali_alphabet_world_screen.dart';
import 'features/learn/presentation/adaptive_learning_screen.dart';
import 'features/learning/screens/letter_learning_screen.dart';
import 'features/learning/screens/vocabulary_screen.dart';
import 'features/learning/screens/reading_progression_screen.dart';
import 'features/learning/screens/sentence_builder_screen.dart';
import 'features/learning/screens/reading_comprehension_screen.dart';
import 'features/learning/screens/curriculum_framework_screen.dart';
import 'features/learn/presentation/content_authoring_preview.dart';
import 'features/learn/presentation/content_management_dashboard.dart';
import 'features/learn/presentation/word_builder_screen.dart';
import 'features/learn/presentation/story_culture_screen.dart';
import 'features/learn/presentation/gamified_learning_screen.dart';
import 'features/learn/presentation/learning_journey_dashboard.dart';
import 'features/learn/presentation/curriculum_dashboard.dart';
import 'features/profile/presentation/parent_dashboard_screen.dart';
import 'features/profile/presentation/family_dashboard_screen.dart';
import 'features/profile/presentation/profile_selection_screen.dart';
import 'features/rewards/presentation/achievement_gallery_screen.dart';
import 'features/voice/domain/speaking_exercise.dart';
import 'features/voice/presentation/speaking_practice_screen.dart';
import 'screens/home_screen.dart';
import 'screens/progress_screen.dart';

void main() {
  final analytics = AnalyticsService(
    consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
    betaConfig: const BetaConfig(
      verboseLogging: true,
      enableDeveloperDiagnostics: true,
      featureFlags: {
        'beta_analytics': true,
        'experimental_rewards': false,
      },
    ),
  );
  final performanceMonitor = const PerformanceMonitor();
  performanceMonitor.markColdStart(startedAt: DateTime.now());
  analytics.trackEvent('AppOpened');
  runApp(MyApp(analyticsService: analytics, performanceMonitor: performanceMonitor));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.analyticsService, required this.performanceMonitor});

  final AnalyticsService analyticsService;
  final PerformanceMonitor performanceMonitor;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nepali Learning App',
      theme: AppTheme.lightTheme(),
      initialRoute: '/profile',
      routes: {
        '/profile': (context) => const ProfileSelectionScreen(),
        '/': (context) => const HomeScreen(),
        '/nepali-alphabet-world': (context) => const NepaliAlphabetWorldScreen(),
        '/learn': (context) => const InteractiveLearningPathScreen(),
        '/adaptive-learning': (context) => const AdaptiveLearningScreen(),
        '/progress': (context) => const ProgressScreen(),
        '/parent-dashboard': (context) => const ParentDashboardScreen(),
        '/family-dashboard': (context) => const FamilyDashboardScreen(),
        '/conversation': (context) => const ConversationScreen(),
        '/education-platform': (context) => const EducationPlatformScreen(),
        '/teacher-dashboard': (context) => const TeacherDashboardScreen(),
        '/classroom-management': (context) => const ClassroomManagementScreen(),
        '/content-ai': (context) => const ContentAiScreen(),
        '/ai-tutor': (context) => const AiTutorScreen(),
        '/lesson-integrated-tutor': (context) => const LessonIntegratedTutorScreen(),
        '/achievements': (context) => const AchievementGalleryScreen(),
        '/content-authoring': (context) => const ContentAuthoringPreview(),
        '/content-management': (context) => const ContentManagementDashboard(),
        '/word-builder': (context) => const WordBuilderScreen(),
        '/story-culture': (context) => const StoryCultureScreen(),
        '/gamified-learning': (context) => const GamifiedLearningScreen(),
        '/learning-journey': (context) => const LearningJourneyDashboard(),
        '/curriculum': (context) => const CurriculumDashboard(),
        '/design-system': (context) => const DesignSystemPreviewScreen(),
        '/letter-learning': (context) => const LetterLearningScreen(),
        '/vocabulary': (context) => const VocabularyScreen(),
        '/reading-progression': (context) => const ReadingProgressionScreen(),
        '/sentence-builder': (context) => const SentenceBuilderScreen(),
        '/reading-comprehension': (context) => const ReadingComprehensionScreen(),
        '/curriculum-framework': (context) => const CurriculumFrameworkScreen(),
        '/speaking-practice': (context) {
          final exercise = ModalRoute.of(context)?.settings.arguments as SpeakingExercise?;
          return SpeakingPracticeScreen(exercise: exercise ?? const SpeakingExercise(
            id: 'demo-speaking',
            lessonId: 'vowel-a',
            targetText: 'अ',
            romanization: 'a',
            audioPath: 'audio/vowel-a.mp3',
            difficulty: 'beginner',
            practiceCount: 0,
          ));
        },
      },
    );
  }
}
