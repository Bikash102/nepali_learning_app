import '../data/practice_session_repository.dart';
import '../domain/pronunciation_feedback_provider.dart';
import '../domain/pronunciation_session.dart';
import '../domain/recording_service.dart';

class PronunciationPracticeController {
  PronunciationPracticeController({
    required this._recordingService,
    required this._feedbackProvider,
    PracticeSessionRepository? sessionRepository,
  }) : _sessionRepository = sessionRepository ?? PracticeSessionRepository();

  final RecordingService _recordingService;
  final PronunciationFeedbackProvider _feedbackProvider;
  final PracticeSessionRepository _sessionRepository;
  PronunciationSession? _currentSession;

  Future<PronunciationSession> startRecording({
    required String lessonId,
    required String targetText,
  }) async {
    await _recordingService.startRecording();
    _currentSession = PronunciationSession(
      lessonId: lessonId,
      targetText: targetText,
      practiceCount: (_currentSession?.practiceCount ?? 0) + 1,
      recordingDurationSeconds: 0,
      feedback: _feedbackProvider.getFeedback(
        hasRecording: false,
        isRetry: false,
        practiceCount: (_currentSession?.practiceCount ?? 0) + 1,
        recordingDurationSeconds: 0,
      ),
      timestamp: DateTime.now(),
      isRecording: true,
    );
    return _currentSession!;
  }

  Future<PronunciationSession> stopRecording({
    required String lessonId,
    required String targetText,
  }) async {
    final recordingPath = await _recordingService.stopRecording();
    final recordingDurationSeconds = _recordingService.lastRecordingDurationSeconds;
    final practiceCount = (_currentSession?.practiceCount ?? 1);
    _currentSession = PronunciationSession(
      lessonId: lessonId,
      targetText: targetText,
      practiceCount: practiceCount,
      recordingDurationSeconds: recordingDurationSeconds,
      feedback: _feedbackProvider.getFeedback(
        hasRecording: true,
        isRetry: false,
        practiceCount: practiceCount,
        recordingDurationSeconds: recordingDurationSeconds,
      ),
      timestamp: DateTime.now(),
      recordingPath: recordingPath,
      hasRecording: true,
      hasPlayback: true,
    );
    await _sessionRepository.saveSession(_currentSession!);
    return _currentSession!;
  }

  Future<PronunciationSession> playbackRecording() async {
    await _recordingService.playRecording();
    if (_currentSession == null) {
      return PronunciationSession(
        lessonId: '',
        targetText: '',
        practiceCount: 0,
        recordingDurationSeconds: 0,
        feedback: 'Great effort!',
        timestamp: DateTime.now(),
      );
    }
    _currentSession = PronunciationSession(
      lessonId: _currentSession!.lessonId,
      targetText: _currentSession!.targetText,
      practiceCount: _currentSession!.practiceCount,
      recordingDurationSeconds: _currentSession!.recordingDurationSeconds,
      feedback: _currentSession!.feedback,
      timestamp: _currentSession!.timestamp,
      recordingPath: _currentSession!.recordingPath,
      hasRecording: _currentSession!.hasRecording,
      hasPlayback: true,
      completed: _currentSession!.completed,
    );
    return _currentSession!;
  }

  Future<PronunciationSession> retryPractice({
    required String lessonId,
    required String targetText,
  }) async {
    await _recordingService.reset();
    final nextPracticeCount = (_currentSession?.practiceCount ?? 0) + 1;
    _currentSession = PronunciationSession(
      lessonId: lessonId,
      targetText: targetText,
      practiceCount: nextPracticeCount,
      recordingDurationSeconds: 0,
      feedback: _feedbackProvider.getFeedback(
        hasRecording: false,
        isRetry: true,
        practiceCount: nextPracticeCount,
        recordingDurationSeconds: 0,
      ),
      timestamp: DateTime.now(),
      isRecording: false,
    );
    return _currentSession!;
  }

  Future<PronunciationSession> completePractice({
    required String lessonId,
    required String targetText,
  }) async {
    final nextPracticeCount = (_currentSession?.practiceCount ?? 1);
    _currentSession = PronunciationSession(
      lessonId: lessonId,
      targetText: targetText,
      practiceCount: nextPracticeCount,
      recordingDurationSeconds: _recordingService.lastRecordingDurationSeconds,
      feedback: _feedbackProvider.getFeedback(
        hasRecording: _currentSession?.hasRecording ?? true,
        isRetry: false,
        practiceCount: nextPracticeCount,
        recordingDurationSeconds: _recordingService.lastRecordingDurationSeconds,
      ),
      timestamp: DateTime.now(),
      recordingPath: _currentSession?.recordingPath,
      hasRecording: _currentSession?.hasRecording ?? true,
      hasPlayback: _currentSession?.hasPlayback ?? true,
      completed: true,
    );
    await _sessionRepository.saveSession(_currentSession!);
    return _currentSession!;
  }

  PronunciationSession? get currentSession => _currentSession;
}
