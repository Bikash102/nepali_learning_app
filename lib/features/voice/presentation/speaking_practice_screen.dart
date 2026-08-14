import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../learn/application/progress_use_case.dart';
import '../../rewards/application/achievement_service.dart';
import '../../rewards/application/daily_mission_service.dart';
import '../application/local_rule_based_feedback_provider.dart';
import '../application/pronunciation_feedback_provider_factory.dart';
import '../application/speaking_practice_progress_service.dart';
import '../application/speaking_practice_session_controller.dart';
import '../domain/speaking_exercise.dart';

class SpeakingPracticeScreen extends StatefulWidget {
  const SpeakingPracticeScreen({super.key, required this.exercise});

  final SpeakingExercise exercise;

  @override
  State<SpeakingPracticeScreen> createState() => _SpeakingPracticeScreenState();
}

class _SpeakingPracticeScreenState extends State<SpeakingPracticeScreen> {
  final SpeakingPracticeProgressService _progressService = SpeakingPracticeProgressService();
  final AchievementService _achievementService = AchievementService();
  final DailyMissionService _dailyMissionService = DailyMissionService();
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  late final SpeakingPracticeSessionController _sessionController;
  bool _isRecording = false;
  bool _hasRecording = false;
  int _practiceCount = 0;
  String _feedback = 'Get ready to speak.';
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    _sessionController = SpeakingPracticeSessionController(
      feedbackProvider: LocalRuleBasedFeedbackProvider(),
    );
    final initialState = _sessionController.resetPractice();
    _feedback = initialState.feedback;
  }

  Future<void> _startRecording() async {
    final status = await Permission.microphone.request();
    if ((status != PermissionStatus.granted) && (status != PermissionStatus.limited)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Microphone access is needed to record your practice.')),
      );
      return;
    }

    final initialState = _sessionController.startRecording();
    setState(() {
      _isRecording = initialState.isRecording;
      _seconds = initialState.seconds;
      _feedback = initialState.feedback;
      _hasRecording = initialState.hasRecording;
      _practiceCount = initialState.practiceCount;
    });
  }

  Future<void> _stopRecording() async {
    final completedState = _sessionController.handleRecordingCompleted(
      seconds: _seconds == 0 ? 1 : _seconds,
      practiceCount: _practiceCount,
      isRetry: false,
    );

    setState(() {
      _isRecording = completedState.isRecording;
      _hasRecording = completedState.hasRecording;
      _practiceCount = completedState.practiceCount;
      _feedback = completedState.feedback;
      _seconds = completedState.seconds;
    });

    final provider = PronunciationFeedbackProviderFactory.create(
      PronunciationFeedbackProviderType.localRuleBased,
    );
    final snapshot = await _progressService.recordPracticeAttempt(
      targetText: widget.exercise.targetText,
      completed: true,
      difficulty: widget.exercise.difficulty,
    );
    await _achievementService.recordPronunciationPractice();
    await _dailyMissionService.updateProgressFromLearning();
    await _progressUseCase.markLessonCompleted(widget.exercise.lessonId);

    if (!mounted) return;
    setState(() {
      _feedback = provider.getFeedback(
        hasRecording: true,
        isRetry: false,
        practiceCount: snapshot.practiceCompleted,
        recordingDurationSeconds: _seconds,
      );
    });
  }

  Future<void> _playSample() async {
    final provider = PronunciationFeedbackProviderFactory.create(
      PronunciationFeedbackProviderType.localRuleBased,
    );
    if (!mounted) return;
    setState(() {
      _feedback = provider.getFeedback(
        hasRecording: false,
        isRetry: false,
        practiceCount: _practiceCount,
        recordingDurationSeconds: _seconds,
      );
    });
  }

  Future<void> _resetPractice() async {
    final resetState = _sessionController.resetPractice();
    setState(() {
      _hasRecording = resetState.hasRecording;
      _practiceCount = resetState.practiceCount;
      _seconds = resetState.seconds;
      _feedback = resetState.feedback;
      _isRecording = resetState.isRecording;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Speaking Practice')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.exercise.targetText,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(widget.exercise.romanization, style: const TextStyle(fontSize: 16, color: Colors.black54)),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Practice flow', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Listen • Repeat • Record • Feedback'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.volume_up, color: Colors.deepPurple),
                          const SizedBox(width: 8),
                          Expanded(child: Text('Try the sound: ${widget.exercise.targetText}')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Privacy and support', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('Recordings stay temporary for now. A parent consent step will be added before any future AI processing.'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 48,
                      backgroundColor: Colors.deepPurple.shade50,
                      child: IconButton(
                        onPressed: _isRecording ? _stopRecording : _startRecording,
                        icon: Icon(_isRecording ? Icons.stop_circle : Icons.mic_none, size: 36),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(_isRecording ? 'Recording...' : 'Tap to speak', style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Timer: $_seconds s', style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Encouraging feedback', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(_feedback),
                      const SizedBox(height: 12),
                      Text('Practice count: $_practiceCount'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _hasRecording ? _playSample : null,
                      icon: const Icon(Icons.replay),
                      label: const Text('Replay sample'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _hasRecording ? _resetPractice : null,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete recording'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
