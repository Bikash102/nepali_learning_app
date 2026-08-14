import 'package:flutter/material.dart';
import '../../../voice/presentation/pronunciation_practice_card.dart';
import '../../application/progress_use_case.dart';
import '../../data/lesson_flow_repository.dart';
import '../../domain/lesson_flow.dart';

class LessonJourneyPage extends StatefulWidget {
  const LessonJourneyPage({super.key, required this.lessonId});

  final String lessonId;

  @override
  State<LessonJourneyPage> createState() => _LessonJourneyPageState();
}

class _LessonJourneyPageState extends State<LessonJourneyPage> {
  final PageController _pageController = PageController();
  final LessonFlowRepository _flowRepository = LessonFlowRepository();
  late final ProgressUseCase _progressUseCase;
  int _currentStep = 0;
  String? _selectedAnswer;

  @override
  void initState() {
    super.initState();
    _progressUseCase = ProgressUseCase();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final flow = _flowRepository.getLessonFlow(widget.lessonId);
    if (flow == null) {
      return const Scaffold(body: Center(child: Text('Lesson not found')));
    }

    final steps = _buildSteps(flow);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nepali Basics'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SafeArea(
        child: Column(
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
                onPageChanged: (index) {
                  setState(() {
                    _currentStep = index;
                  });
                },
                itemBuilder: (context, index) {
                  return steps[index];
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSteps(LessonFlow flow) {
    return [
      _WelcomeStep(flow: flow, onNext: _nextStep),
      _ListenStep(flow: flow, onNext: _nextStep),
      _RecognizeStep(flow: flow, onNext: _nextStep, onSelectAnswer: _setAnswer),
      _TraceStep(flow: flow, onNext: _nextStep),
      PronunciationPracticeCard(
        lessonId: widget.lessonId,
        targetText: flow.letter,
        onComplete: _nextStep,
      ),
      _QuizStep(
        flow: flow,
        onNext: _nextStep,
        onSelectAnswer: _setAnswer,
        selectedAnswer: _selectedAnswer,
      ),
      _CelebrationStep(flow: flow, onNext: _finishJourney),
    ];
  }

  void _setAnswer(String answer) {
    setState(() {
      _selectedAnswer = answer;
    });
  }

  void _nextStep() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _finishJourney() async {
    await _progressUseCase.markLessonCompleted(widget.lessonId);
    if (!mounted) return;
    Navigator.of(context).pop();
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
          const Text(
            'Welcome!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(flow.explanation, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 24),
          Center(
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(flow.letter, style: const TextStyle(fontSize: 56)),
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              child: const Text('Start learning'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ListenStep extends StatelessWidget {
  const _ListenStep({required this.flow, required this.onNext});

  final LessonFlow flow;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Listen',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(flow.audioHint, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 24),
          Center(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.volume_up),
              label: Text('Play ${flow.letter}'),
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecognizeStep extends StatelessWidget {
  const _RecognizeStep({
    required this.flow,
    required this.onNext,
    required this.onSelectAnswer,
  });

  final LessonFlow flow;
  final VoidCallback onNext;
  final ValueChanged<String> onSelectAnswer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Recognize',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('Tap the correct letter.'),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            children: flow.quizOptions
                .map(
                  (option) => ElevatedButton(
                    onPressed: () => onSelectAnswer(option),
                    child: Text(option),
                  ),
                )
                .toList(),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
    );
  }
}

class _TraceStep extends StatelessWidget {
  const _TraceStep({required this.flow, required this.onNext});

  final LessonFlow flow;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trace',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text('Trace the letter ${flow.letter} with your finger.'),
          const SizedBox(height: 24),
          Container(
            height: 180,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.deepPurple.shade200),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(flow.letter, style: const TextStyle(fontSize: 72)),
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              child: const Text('Continue'),
            ),
          ),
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
          const Text(
            'Quiz',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(flow.quizQuestion),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            children: flow.quizOptions
                .map(
                  (option) => ElevatedButton(
                    onPressed: () => onSelectAnswer(option),
                    child: Text(option),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          if (selectedAnswer != null)
            Text(
              'You chose $selectedAnswer',
              style: const TextStyle(fontSize: 16),
            ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              child: const Text('Finish quiz'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CelebrationStep extends StatelessWidget {
  const _CelebrationStep({required this.flow, required this.onNext});

  final LessonFlow flow;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Celebration!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('You completed your first lesson!'),
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                const Icon(Icons.stars, size: 56, color: Colors.amber),
                const SizedBox(height: 8),
                Text('+10 XP • ⭐ earned', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text(
                  flow.rewardMessage,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onNext,
              child: const Text('Finish and return'),
            ),
          ),
        ],
      ),
    );
  }
}
