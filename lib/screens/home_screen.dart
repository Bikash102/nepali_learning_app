import 'package:flutter/material.dart';
import '../core/design_system/design_system.dart';
import '../features/learn/application/learning_path_service.dart';
import '../features/learn/application/lesson_session_service.dart';
import '../features/learn/application/next_recommended_lesson_service.dart';
import '../features/learn/application/progress_use_case.dart';
import '../features/learn/data/content_repository.dart';
import '../features/learn/presentation/featured_lessons.dart';
import '../features/learn/presentation/learning_pillars.dart';
import '../features/learn/presentation/next_recommended_lesson_card.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/learn/presentation/content_authoring_preview.dart';
import '../features/learn/presentation/lesson_flow/mascot_widget.dart';
import '../features/profile/presentation/parent_dashboard_screen.dart';
import '../features/rewards/presentation/achievement_gallery_screen.dart';
import '../features/rewards/presentation/daily_challenge_card.dart';
import '../features/rewards/presentation/daily_mission_card.dart';
import '../features/rewards/presentation/streak_card.dart';
import '../features/learn/presentation/lesson_flow/lesson_play_screen.dart';
import '../features/voice/domain/speaking_exercise.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProfileRepository _profileRepository = ProfileRepository();
  final ContentRepository _contentRepository = ContentRepository();
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  final LessonSessionService _sessionService = LessonSessionService();
  final LearningPathService _learningPathService = const LearningPathService();
  String _profileName = 'Aarav';
  int _completedLessons = 0;
  int _xp = 0;
  NextRecommendedLessonRecommendation _recommendation =
      const NextRecommendedLessonRecommendation(
        kind: RecommendationKind.dailyPractice,
        reason: 'Start with a short practice',
      );

  @override
  void initState() {
    super.initState();
    _loadProfile();
    _loadRecommendation();
  }

  Future<void> _loadProfile() async {
    final saved = await _profileRepository.getProfile();
    if (!mounted) return;
    setState(() {
      _profileName = saved ?? 'Aarav';
    });
  }

  Future<void> _loadRecommendation() async {
    final progressItems = await _progressUseCase.getAllProgress();
    final summary = await _progressUseCase.getSummary();
    final completedLessonIds = progressItems
        .where((item) => item.completed)
        .map((item) => item.lessonId)
        .toSet();
    final sessions = <String, LessonSession>{};
    final lessons = _contentRepository.getAllLessons();
    for (final lesson in lessons) {
      final session = await _sessionService.getSession(lesson.id);
      if (session != null) {
        sessions[lesson.id] = session;
      }
    }

    if (!mounted) return;
    final service = NextRecommendedLessonService(
      learningPathService: _learningPathService,
    );
    setState(() {
      _completedLessons = summary.completedLessons;
      _xp = summary.xp;
      _recommendation = service.getRecommendation(
        lessons: lessons,
        completedLessonIds: completedLessonIds,
        sessions: sessions,
        profile: null,
      );
    });
  }

  void _continueLearning() {
    final lesson = _recommendation.lesson;
    if (lesson != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => LessonPlayScreen(lessonId: lesson.id),
        ),
      );
      return;
    }

    Navigator.pushNamed(context, '/learn');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nepali Bhasha AI'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  MascotWidget(state: MascotState.happy, size: 72),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hello, $_profileName!', style: AppTypography.title.copyWith(color: AppColors.onSurface)),
                        const SizedBox(height: AppSpacing.xs),
                        Text('Let\'s learn a little Nepali today.', style: AppTypography.body.copyWith(color: AppColors.onSurfaceVariant)),
                        const SizedBox(height: AppSpacing.xs),
                        Text('Tap continue learning to begin.', style: AppTypography.caption.copyWith(color: AppColors.onSurfaceVariant)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Your progress', style: AppTypography.body.copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: AppSpacing.xs),
                          Text('Completed $_completedLessons lessons • $_xp XP', style: AppTypography.caption.copyWith(color: AppColors.onSurfaceVariant)),
                        ],
                      ),
                    ),
                    const Icon(Icons.stars, color: AppColors.reward),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Start learning',
                subtitle: 'Open Nepali Alphabet and begin स्वर Flashcards',
                leading: const Icon(Icons.menu_book, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/nepali-alphabet-world'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Letter learning module',
                subtitle: 'Explore a child-friendly letter, sound, matra, and word experience',
                leading: const Icon(Icons.abc, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/letter-learning'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Vocabulary explorer',
                subtitle: 'Browse words by letter, category, and difficulty',
                leading: const Icon(Icons.book_outlined, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/vocabulary'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Reading progression',
                subtitle: 'Follow sentences, grammar, and reading growth',
                leading: const Icon(Icons.menu_book_outlined, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/reading-progression'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Sentence builder',
                subtitle: 'Arrange words into real Nepali sentences',
                leading: const Icon(Icons.sort_by_alpha, color: AppColors.quiz),
                onTap: () => Navigator.pushNamed(context, '/sentence-builder'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Reading comprehension',
                subtitle: 'Read a short story and answer simple questions',
                leading: const Icon(Icons.auto_stories, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/reading-comprehension'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Curriculum framework',
                subtitle: 'Explore age-based standards and learning outcomes',
                leading: const Icon(Icons.school_outlined, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/curriculum-framework'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'See progress',
                subtitle: 'Track your learning journey',
                leading: const Icon(Icons.insights, color: AppColors.progress),
                onTap: () => Navigator.pushNamed(context, '/progress'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Open parent dashboard',
                subtitle: 'A simple view for parents and caregivers',
                leading: const Icon(Icons.family_restroom, color: AppColors.secondary),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ParentDashboardScreen()),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Family learning dashboard',
                subtitle: 'Support the child journey with weekly reports and family activities',
                leading: const Icon(Icons.groups, color: AppColors.secondary),
                onTap: () => Navigator.pushNamed(context, '/family-dashboard'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Open achievement gallery',
                subtitle: 'See what you learned and achieved',
                leading: const Icon(Icons.emoji_events, color: AppColors.reward),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AchievementGalleryScreen()),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Adaptive learning',
                subtitle: 'Explore the learner profile, review queue, and next-step recommendation',
                leading: const Icon(Icons.auto_mode, color: AppColors.primary),
                onTap: () => Navigator.pushNamed(context, '/adaptive-learning'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Learning journey',
                subtitle: 'Explore the full world-based learning path for the child journey',
                leading: const Icon(Icons.map_outlined, color: AppColors.primary),
                onTap: () => Navigator.pushNamed(context, '/learning-journey'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Curriculum engine',
                subtitle: 'View the structured, data-driven curriculum for stages, themes, and age groups',
                leading: const Icon(Icons.school_outlined, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/curriculum'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'AI tutor',
                subtitle: 'Talk with a kind, child-safe tutor for letters, words, conversation, and pronunciation',
                leading: const Icon(Icons.smart_toy_outlined, color: AppColors.primary),
                onTap: () => Navigator.pushNamed(context, '/ai-tutor'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Lesson-integrated tutor',
                subtitle: 'Use real lesson content, vocabulary, audio, quiz, and reward data in the tutor experience',
                leading: const Icon(Icons.link_outlined, color: AppColors.lesson),
                onTap: () => Navigator.pushNamed(context, '/lesson-integrated-tutor'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Try speaking practice',
                subtitle: 'Listen, repeat, record, and get gentle feedback',
                leading: const Icon(Icons.record_voice_over, color: AppColors.speaking),
                onTap: () => Navigator.pushNamed(
                  context,
                  '/speaking-practice',
                  arguments: const SpeakingExercise(
                    id: 'speaking-demo',
                    lessonId: 'vowel-a',
                    targetText: 'अ',
                    romanization: 'a',
                    audioPath: 'audio/vowel-a.mp3',
                    difficulty: 'beginner',
                    practiceCount: 0,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Start conversation practice',
                subtitle: 'Practice Nepali speaking with guided dialogues',
                leading: const Icon(Icons.chat_bubble, color: AppColors.quiz),
                onTap: () => Navigator.pushNamed(context, '/conversation'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Education platform preview',
                subtitle: 'Explore the role-based classroom architecture',
                leading: const Icon(Icons.school, color: AppColors.secondary),
                onTap: () => Navigator.pushNamed(context, '/education-platform'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Content & AI ecosystem preview',
                subtitle: 'Explore modular content packs and AI service interfaces',
                leading: const Icon(Icons.auto_awesome, color: AppColors.primary),
                onTap: () => Navigator.pushNamed(context, '/content-ai'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Content authoring preview',
                subtitle: 'See the JSON-driven lesson template for rapid authoring',
                leading: const Icon(Icons.edit_note, color: AppColors.lesson),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContentAuthoringPreview()),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                title: 'Content management',
                subtitle: 'Create, validate, publish, and review learning content with a reusable workflow',
                leading: const Icon(Icons.folder_open, color: AppColors.primary),
                onTap: () => Navigator.pushNamed(context, '/content-management'),
              ),
              const SizedBox(height: AppSpacing.md),
              AppOutlineButton(
                label: 'Open design system preview',
                semanticLabel: 'Open design system preview',
                icon: Icons.palette_outlined,
                onPressed: () => Navigator.pushNamed(context, '/design-system'),
              ),
              const SizedBox(height: AppSpacing.xl),
              NextRecommendedLessonCard(
                recommendation: _recommendation,
                onContinue: _continueLearning,
              ),
              const SizedBox(height: 24),
              const DailyMissionCard(),
              const SizedBox(height: 24),
              const StreakCard(),
              const SizedBox(height: 24),
              const DailyChallengeCard(),
              const SizedBox(height: 24),
              const LearningPillars(),
              const SizedBox(height: 24),
              const FeaturedLessons(),
            ],
          ),
        ),
      ),
    );
  }
}
