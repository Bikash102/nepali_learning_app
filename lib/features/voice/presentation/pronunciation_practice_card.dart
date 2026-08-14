import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/beta/beta_config.dart';
import '../../learn/application/progress_use_case.dart';
import '../../rewards/application/achievement_service.dart';
import '../../rewards/application/daily_mission_service.dart';
import '../../rewards/domain/achievement.dart';
import '../application/positive_feedback_provider.dart';
import '../application/pronunciation_practice_controller.dart';
import '../data/local_audio_recording_service.dart';
import '../data/offline_pronunciation_analysis_service.dart';
import '../domain/pronunciation_result.dart';
import '../domain/pronunciation_session.dart';
import 'voice_player.dart';
import 'voice_recorder.dart';

class PronunciationPracticeCard extends StatefulWidget {
  const PronunciationPracticeCard({
    super.key,
    required this.lessonId,
    required this.targetText,
    required this.onComplete,
  });

  final String lessonId;
  final String targetText;
  final VoidCallback onComplete;

  @override
  State<PronunciationPracticeCard> createState() => _PronunciationPracticeCardState();
}

class _PronunciationPracticeCardState extends State<PronunciationPracticeCard> {
  final OfflinePronunciationAnalysisService _analysisService =
      OfflinePronunciationAnalysisService();
  final AchievementService _achievementService = AchievementService();
  final AnalyticsService _analyticsService = AnalyticsService(
    consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
    betaConfig: const BetaConfig(verboseLogging: true),
  );
  final ProgressUseCase _progressUseCase = ProgressUseCase();
  late final PronunciationPracticeController _controller;
  bool _isRecording = false;
  bool _hasRecording = false;
  int _attempts = 0;
  PronunciationResult? _result;
  PronunciationSession? _session;

  @override
  void initState() {
    super.initState();
    _controller = PronunciationPracticeController(
      recordingService: LocalAudioRecordingService(),
      feedbackProvider: PositiveFeedbackProvider(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Speak',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            'Listen, repeat, and record the sound for ${widget.targetText}.',
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          VoicePlayer(
            targetText: widget.targetText,
            onPlay: () async {
              final session = await _controller.playbackRecording();
              if (!mounted) return;
              setState(() {
                _session = session;
                _hasRecording = session.hasRecording;
              });
            },
          ),
          const SizedBox(height: 12),
          VoiceRecorder(
            targetText: widget.targetText,
            onRecord: () async {
              await _analyticsService.trackEvent(
                'PronunciationPracticeStarted',
                properties: {'lessonId': widget.lessonId, 'targetText': widget.targetText},
              );
              final session = await _controller.startRecording(
                lessonId: widget.lessonId,
                targetText: widget.targetText,
              );
              if (!mounted) return;
              setState(() {
                _session = session;
                _isRecording = session.isRecording;
                _hasRecording = session.hasRecording;
                _attempts = session.practiceCount;
              });
            },
            onStop: () async {
              final session = await _controller.stopRecording(
                lessonId: widget.lessonId,
                targetText: widget.targetText,
              );
              if (!mounted) return;
              setState(() {
                _session = session;
                _isRecording = false;
                _hasRecording = session.hasRecording;
                _attempts = session.practiceCount;
              });
            },
            onRetry: () async {
              final session = await _controller.retryPractice(
                lessonId: widget.lessonId,
                targetText: widget.targetText,
              );
              if (!mounted) return;
              setState(() {
                _session = session;
                _isRecording = session.isRecording;
                _hasRecording = false;
                _attempts = session.practiceCount;
              });
            },
          ),
          const SizedBox(height: 20),
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _isRecording ? 140 : 120,
              height: _isRecording ? 140 : 120,
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () async {
                  if (_isRecording) {
                    final session = await _controller.stopRecording(
                      lessonId: widget.lessonId,
                      targetText: widget.targetText,
                    );
                    if (!mounted) return;
                    setState(() {
                      _isRecording = false;
                      _hasRecording = session.hasRecording;
                      _attempts = session.practiceCount;
                      _session = session;
                    });
                  } else {
                    final session = await _controller.startRecording(
                      lessonId: widget.lessonId,
                      targetText: widget.targetText,
                    );
                    if (!mounted) return;
                    setState(() {
                      _isRecording = session.isRecording;
                      _attempts = session.practiceCount;
                      _session = session;
                    });
                  }

                  if (_isRecording) {
                    return;
                  }

                  final result = await _analysisService.analyze(
                    targetText: widget.targetText,
                    recognizedText: widget.targetText,
                    recordingPath: _hasRecording ? 'child_recording.wav' : null,
                    attempts: _attempts,
                  );

                  await _analyticsService.trackEvent(
                    'PronunciationPracticeCompleted',
                    properties: {'lessonId': widget.lessonId, 'attempts': _attempts},
                  );
                  await _progressUseCase.markLessonCompleted(widget.lessonId);
                  final previousAchievements = await _achievementService.getAchievements();
                  final updatedAchievements = await _achievementService.recordPronunciationPractice();
                  await DailyMissionService().updateProgressFromLearning();
                  final completedSession = await _controller.completePractice(
                    lessonId: widget.lessonId,
                    targetText: widget.targetText,
                  );
                  if (!mounted) return;
                  setState(() {
                    _hasRecording = completedSession.hasRecording;
                    _result = result;
                    _session = completedSession;
                  });
                  await _showUnlockCelebration(previousAchievements, updatedAchievements);
                },
                icon: Icon(
                  _isRecording ? Icons.stop_circle : Icons.mic,
                  size: 40,
                  color: Colors.deepPurple,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              _isRecording ? 'Recording...' : 'Tap to record',
              style: const TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 20),
          if (_result != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _session?.feedback ?? _result!.feedback,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_session != null)
                    Text('Practices: ${_session!.practiceCount} • ${_session!.recordingDurationSeconds}s'),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _result!.tips
                        .map((tip) => Chip(label: Text(tip)))
                        .toList(),
                  ),
                ],
              ),
            ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.onComplete,
              child: const Text('Continue'),
            ),
          ),
        ],
      ),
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
                const Text('🎤', style: TextStyle(fontSize: 36)),
                const SizedBox(height: 8),
                const Text('Nice voice!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(achievement.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(achievement.description),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Keep going'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
