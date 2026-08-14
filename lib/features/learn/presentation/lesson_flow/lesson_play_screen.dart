import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/beta/beta_config.dart';
import '../../../rewards/application/achievement_service.dart';
import '../../../rewards/domain/achievement.dart';
import '../../application/lesson_session_service.dart';
import '../../application/progress_use_case.dart';
import '../../data/content_repository.dart';
import '../../data/lesson_flow_repository.dart';
import '../../domain/lesson.dart';
import '../../domain/lesson_flow.dart';
import '../../../voice/presentation/pronunciation_practice_card.dart';
import 'celebration_overlay.dart';
import 'flashcard_widget.dart';
import 'lesson_audio_player_widget.dart';
import 'lesson_quiz_card.dart';
import 'lesson_tracing_widget.dart';
import 'mascot_widget.dart';

class LessonPlayScreen extends StatefulWidget {
  const LessonPlayScreen({super.key, required this.lessonId});

  final String lessonId;

  @override
  State<LessonPlayScreen> createState() => _LessonPlayScreenState();
}

class _LessonPlayScreenState extends State<LessonPlayScreen> {
  final PageController _pageController = PageController();
  final LessonFlowRepository _flowRepository = LessonFlowRepository();
  final LessonSessionService _sessionService = LessonSessionService();
  final AchievementService _achievementService = AchievementService();
  final ContentRepository _contentRepository = ContentRepository();
  final AnalyticsService _analyticsService = AnalyticsService(
    consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
    betaConfig: const BetaConfig(verboseLogging: true),
  );
  late final ProgressUseCase _progressUseCase;
  late final Lesson? _lesson;
  late final LessonFlow _flow;
  int _currentStep = 0;
  String? _selectedAnswer;
  bool _completed = false;
  bool _showCelebration = false;
  late final AudioPlayer _audioPlayer;

  static const List<String> _swarLessonOrder = <String>[
    'vowel-a',
    'vowel-aa',
    'vowel-i',
    'vowel-ee',
    'vowel-u',
    'vowel-uu',
    'vowel-ru',
    'vowel-e',
    'vowel-ai',
    'vowel-o',
    'vowel-au',
  ];

  static const List<String> _vyanjanLessonOrder = <String>[
    'consonant-ka',
    'consonant-kha',
    'consonant-ga',
    'consonant-gha',
    'consonant-nga',
    'consonant-ca',
    'consonant-cha',
    'consonant-ja',
    'consonant-jha',
    'consonant-nya',
    'consonant-ta',
    'consonant-tha',
    'consonant-da',
    'consonant-dha',
    'consonant-na',
    'consonant-ta2',
    'consonant-tha2',
    'consonant-da2',
    'consonant-dha2',
    'consonant-na2',
    'consonant-pa',
    'consonant-pha',
    'consonant-ba',
    'consonant-bha',
    'consonant-ma',
    'consonant-ya',
    'consonant-ra',
    'consonant-la',
    'consonant-va',
    'consonant-sha',
    'consonant-sha2',
    'consonant-sa',
    'consonant-ha',
  ];

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    debugPrint('[AudioDebug] AudioPlayer initialized for lesson flow.');
    _progressUseCase = ProgressUseCase();
    _lesson = _contentRepository.getLessonById(widget.lessonId);
    debugPrint(
      '[AudioDebug] selected vowel lesson: ${_lesson?.title ?? 'unknown'} (${_lesson?.id ?? 'unknown'})',
    );
    debugPrint('[AudioDebug] lesson audioReferences: ${_lesson?.audioReferences ?? const []}');
    _analyticsService.trackEvent('LessonStarted', properties: {'lessonId': widget.lessonId});
    _flow = _flowRepository.getLessonFlow(widget.lessonId) ??
        LessonFlow(
          id: widget.lessonId,
          title: 'Lesson',
          letter: 'अ',
          explanation: 'A simple lesson for learning.',
          audioHint: 'Listen carefully.',
          quizQuestion: 'Choose the right answer.',
          quizOptions: const ['अ', 'आ', 'इ', 'ई'],
          rewardMessage: 'Great work!',
        );
    _loadSavedSession();
  }

  Future<void> _loadSavedSession() async {
    final session = await _sessionService.getSession(widget.lessonId);
    if (!mounted) return;
    if (session != null) {
      setState(() {
        _currentStep = session.currentStep;
        _completed = session.completed;
      });
      if (session.currentStep > 0) {
        _pageController.jumpToPage(session.currentStep);
      }
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_lesson == null) {
      return const Scaffold(body: Center(child: Text('Lesson not found')));
    }

    final completionPlan = _completionPlanForLesson(widget.lessonId);
    final steps = _buildSteps(completionPlan);

    return Scaffold(
      appBar: AppBar(
        title: Text(_lesson.title),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                children: [
                  Text('Step ${_currentStep + 1}/${steps.length}'),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: (_currentStep + 1) / steps.length,
                      backgroundColor: Colors.deepPurple.shade100,
                      color: Colors.deepPurple,
                    ),
                  ),
                ],
              ),
            ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: steps.length,
                    onPageChanged: (index) async {
                      setState(() {
                        _currentStep = index;
                      });
                      await _sessionService.saveSession(
                        lessonId: widget.lessonId,
                        currentStep: index,
                        completed: _completed,
                      );
                    },
                    itemBuilder: (context, index) => steps[index],
                  ),
                ),
              ],
            ),
            CelebrationOverlay(visible: _showCelebration, message: 'Great job!'),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSteps(_LessonCompletionPlan completionPlan) {
    return [
      _WelcomeStep(flow: _flow, onNext: _nextStep),
      _ListenStep(
        flow: _flow,
        lesson: _lesson!,
        onNext: _nextStep,
        onFlashCardAudioPlay: () => _playLessonAudio(trigger: 'flashcard_replay'),
        onListenButtonPlay: () => _playLessonAudio(trigger: 'listen_button_play'),
      ),
      _TraceStep(flow: _flow, onNext: _handleTraceComplete),
      PronunciationPracticeCard(
        lessonId: widget.lessonId,
        targetText: _flow.letter,
        onComplete: _nextStep,
      ),
      _QuizStep(
        flow: _flow,
        onNext: _nextStep,
        onSelectAnswer: _setAnswer,
        selectedAnswer: _selectedAnswer,
      ),
      _RewardStep(
        flow: _flow,
        title: completionPlan.title,
        subtitle: completionPlan.subtitle,
        buttonLabel: completionPlan.buttonLabel,
        onNext: _handleCompletionAction,
      ),
    ];
  }

  String _normalizeAssetPath(String rawPath) {
    final trimmed = rawPath.trim();
    if (trimmed.startsWith('assets/')) {
      return trimmed.substring('assets/'.length);
    }
    return trimmed;
  }

  Future<void> _playLessonAudio({required String trigger}) async {
    final lesson = _lesson;
    if (lesson == null) {
      debugPrint('[AudioDebug] play() not called: lesson is null. trigger=$trigger');
      return;
    }

    final selectedVowel = lesson.characters.isNotEmpty ? lesson.characters.first : lesson.title;
    final rawPath = lesson.audioReferences.isNotEmpty ? lesson.audioReferences.first : '';
    final normalizedPath = _normalizeAssetPath(rawPath);

    debugPrint('[AudioDebug] selected vowel: $selectedVowel (${lesson.id})');
    debugPrint('[AudioDebug] audio path received: $rawPath');

    if (normalizedPath.isEmpty) {
      debugPrint('[AudioDebug] play() not called: empty audio path. trigger=$trigger');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Audio is not available for this lesson yet.')),
      );
      return;
    }

    try {
      debugPrint('[AudioDebug] play() called. trigger=$trigger asset=$normalizedPath');
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(normalizedPath));
    } catch (error, stackTrace) {
      debugPrint('[AudioDebug] playback error: $error');
      debugPrint('[AudioDebug] stack: $stackTrace');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Audio playback failed: $error')),
      );
    }
  }

  void _setAnswer(String answer) {
    setState(() {
      _selectedAnswer = answer;
    });
  }

  Future<void> _handleTraceComplete(bool completed) async {
    if (completed) {
      await _nextStep();
    }
  }

  Future<void> _nextStep() async {
    if (_currentStep < 5) {
      setState(() {
        _showCelebration = true;
      });
      await _analyticsService.trackEvent('LessonStarted', properties: {'lessonId': widget.lessonId, 'step': _currentStep + 1});
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      await _sessionService.saveSession(
        lessonId: widget.lessonId,
        currentStep: _currentStep + 1,
        completed: _completed,
      );
      await Future<void>.delayed(const Duration(milliseconds: 350));
      if (!mounted) return;
      setState(() {
        _showCelebration = false;
      });
    }
  }

  Future<void> _finishLesson() async {
    setState(() {
      _completed = true;
    });
    await _analyticsService.trackEvent('LessonCompleted', properties: {'lessonId': widget.lessonId});
    final previousAchievements = await _achievementService.getAchievements();
    await _progressUseCase.markLessonCompleted(widget.lessonId);
    final updatedAchievements = await _achievementService.recordLessonCompleted();
    await _sessionService.saveSession(
      lessonId: widget.lessonId,
      currentStep: 5,
      completed: true,
    );
    await _showUnlockCelebration(previousAchievements, updatedAchievements);
  }

  Future<void> _handleCompletionAction() async {
    await _finishLesson();
    if (!mounted) return;

    final completionPlan = _completionPlanForLesson(widget.lessonId);
    switch (completionPlan.nextAction) {
      case _CompletionAction.nextLesson:
        if (completionPlan.nextLessonId == null) {
          return;
        }
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => LessonPlayScreen(lessonId: completionPlan.nextLessonId!),
          ),
        );
        return;
      case _CompletionAction.startVyanjan:
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const LessonPlayScreen(lessonId: 'consonant-ka'),
          ),
        );
        return;
      case _CompletionAction.returnToPath:
        if (!mounted) return;
        Navigator.of(context).pop();
        return;
    }
  }

  _LessonCompletionPlan _completionPlanForLesson(String lessonId) {
    final swarIndex = _swarLessonOrder.indexOf(lessonId);
    if (swarIndex != -1) {
      if (swarIndex == _swarLessonOrder.length - 1) {
        return const _LessonCompletionPlan(
          title: 'स्वर पूरा भयो!',
          subtitle: 'अब व्यञ्जन सिकौँ',
          buttonLabel: 'Start Vyanjan',
          nextAction: _CompletionAction.startVyanjan,
        );
      }

      return _LessonCompletionPlan(
        title: 'Great job!',
        subtitle: 'You completed this letter. Ready for the next one?',
        buttonLabel: 'Next Letter',
        nextAction: _CompletionAction.nextLesson,
        nextLessonId: _swarLessonOrder[swarIndex + 1],
      );
    }

    final vyanjanIndex = _vyanjanLessonOrder.indexOf(lessonId);
    if (vyanjanIndex != -1) {
      if (vyanjanIndex < _vyanjanLessonOrder.length - 1) {
        return _LessonCompletionPlan(
          title: 'Great job!',
          subtitle: 'You completed this letter. Ready for the next one?',
          buttonLabel: 'Next Letter',
          nextAction: _CompletionAction.nextLesson,
          nextLessonId: _vyanjanLessonOrder[vyanjanIndex + 1],
        );
      }

      return const _LessonCompletionPlan(
        title: 'व्यञ्जन पूरा भयो!',
        subtitle: 'Adventure Path मा फर्कौँ',
        buttonLabel: 'Back to Adventure Path',
        nextAction: _CompletionAction.returnToPath,
      );
    }

    return const _LessonCompletionPlan(
      title: 'Great job!',
      subtitle: 'You completed this lesson.',
      buttonLabel: 'Continue',
      nextAction: _CompletionAction.returnToPath,
    );
  }

  Future<void> _showUnlockCelebration(
    List<Achievement> previousAchievements,
    List<Achievement> updatedAchievements,
  ) async {
    final newlyUnlocked = updatedAchievements.where((achievement) {
      final wasUnlockedBefore = previousAchievements.any(
        (previous) => previous.id == achievement.id && previous.status == 'unlocked',
      );
      return achievement.status == 'unlocked' && !wasUnlockedBefore;
    }).toList();

    if (newlyUnlocked.isEmpty) {
      return;
    }

    try {
      await SystemSound.play(SystemSoundType.alert);
    } catch (_) {}

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        final achievement = newlyUnlocked.first;
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🎉', style: TextStyle(fontSize: 40)),
                const SizedBox(height: 8),
                const Text('Congratulations!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(achievement.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(achievement.description, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Celebrate'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep({required this.flow, required this.onNext});

  final LessonFlow flow;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Welcome!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Let\'s learn together with a happy little step.', style: TextStyle(fontSize: 16, color: Colors.black54)),
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                MascotWidget(
                  state: MascotState.happy,
                  message: 'तिमी तयार होस!'
                ),
                const SizedBox(height: 16),
                Text(flow.explanation, style: const TextStyle(fontSize: 18)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 8),
                Expanded(child: Text('Today we will learn ${flow.letter} and earn a shiny reward.')),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: onNext, child: const Text('Start lesson')),
          ),
        ],
      ),
    );
  }
}

class _ListenStep extends StatelessWidget {
  const _ListenStep({
    required this.flow,
    required this.lesson,
    required this.onNext,
    required this.onFlashCardAudioPlay,
    required this.onListenButtonPlay,
  });

  final LessonFlow flow;
  final Lesson lesson;
  final VoidCallback onNext;
  final VoidCallback onFlashCardAudioPlay;
  final VoidCallback onListenButtonPlay;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Listen', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(flow.audioHint, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          FlashCardWidget(
            character: lesson.characters.isNotEmpty ? lesson.characters.first : lesson.title,
            romanization: lesson.romanization,
            meaning: lesson.englishMeaning.isNotEmpty ? lesson.englishMeaning : flow.explanation,
            exampleWord: lesson.exampleWord,
            onAudioPlay: onFlashCardAudioPlay,
          ),
          const SizedBox(height: 16),
          LessonAudioPlayerWidget(
            label: 'Hear ${flow.letter}',
            onPlay: onListenButtonPlay,
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: onNext, child: const Text('Continue')),
          ),
        ],
      ),
    );
  }
}

class _TraceStep extends StatelessWidget {
  const _TraceStep({required this.flow, required this.onNext});

  final LessonFlow flow;
  final ValueChanged<bool> onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Trace', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text('Trace the letter ${flow.letter} with your finger.', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          LessonTracingWidget(letter: flow.letter, onComplete: onNext),
          const Spacer(),
        ],
      ),
    );
  }
}

class _QuizStep extends StatelessWidget {
  const _QuizStep({
    required this.flow,
    required this.onNext,
    required this.onSelectAnswer,
    required this.selectedAnswer,
  });

  final LessonFlow flow;
  final VoidCallback onNext;
  final ValueChanged<String> onSelectAnswer;
  final String? selectedAnswer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quiz', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          LessonQuizCard(
            question: flow.quizQuestion,
            options: flow.quizOptions,
            selectedAnswer: selectedAnswer,
            onSelect: onSelectAnswer,
            onContinue: onNext,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _RewardStep extends StatelessWidget {
  const _RewardStep({
    required this.flow,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onNext,
  });

  final LessonFlow flow;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final Future<void> Function() onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(subtitle, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                MascotWidget(state: MascotState.celebration, message: 'Great job!'),
                const SizedBox(height: 12),
                const Icon(Icons.stars, size: 56, color: Colors.amber),
                const SizedBox(height: 8),
                Text('+10 XP • ⭐ earned', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text(flow.rewardMessage, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async => onNext(),
              child: Text(buttonLabel),
            ),
          ),
        ],
      ),
    );
  }
}

enum _CompletionAction {
  nextLesson,
  startVyanjan,
  returnToPath,
}

class _LessonCompletionPlan {
  const _LessonCompletionPlan({
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.nextAction,
    this.nextLessonId,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;
  final _CompletionAction nextAction;
  final String? nextLessonId;
}
