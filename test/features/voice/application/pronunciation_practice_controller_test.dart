import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/voice/application/pronunciation_practice_controller.dart';
import 'package:nepali_learning_app/features/voice/data/practice_session_repository.dart';
import 'package:nepali_learning_app/features/voice/domain/pronunciation_feedback_provider.dart';
import 'package:nepali_learning_app/features/voice/domain/pronunciation_session.dart';
import 'package:nepali_learning_app/features/voice/domain/recording_service.dart';

class FakeRecordingService implements RecordingService {
  @override
  bool isRecording = false;

  @override
  bool hasRecording = false;

  @override
  bool isPlaying = false;

  @override
  String? currentRecordingPath;

  @override
  int lastRecordingDurationSeconds = 0;

  @override
  Future<void> startRecording() async {
    isRecording = true;
  }

  @override
  Future<String?> stopRecording() async {
    isRecording = false;
    hasRecording = true;
    lastRecordingDurationSeconds = 3;
    currentRecordingPath = 'fake_recording.wav';
    return currentRecordingPath;
  }

  @override
  Future<void> playRecording() async {
    isPlaying = true;
  }

  @override
  Future<void> reset() async {
    isRecording = false;
    hasRecording = false;
    isPlaying = false;
    currentRecordingPath = null;
    lastRecordingDurationSeconds = 0;
  }
}

class FakeFeedbackProvider implements PronunciationFeedbackProvider {
  @override
  String getFeedback({
    required bool hasRecording,
    required bool isRetry,
    required int practiceCount,
    required int recordingDurationSeconds,
  }) {
    if (!hasRecording) {
      return 'Great effort!';
    }
    if (practiceCount > 1) {
      return 'You\'re improving!';
    }
    return 'Nice speaking!';
  }
}

class FakePracticeSessionRepository extends PracticeSessionRepository {
  final sessions = <String, PronunciationSession>{};

  @override
  Future<void> saveSession(PronunciationSession session) async {
    sessions[session.lessonId] = session;
  }

  @override
  Future<List<PronunciationSession>> getAllSessions() async {
    return sessions.values.toList();
  }
}

void main() {
  group('PronunciationPracticeController', () {
    test('starts recording and updates the current session state', () async {
      final controller = PronunciationPracticeController(
        recordingService: FakeRecordingService(),
        feedbackProvider: FakeFeedbackProvider(),
        sessionRepository: FakePracticeSessionRepository(),
      );

      final session = await controller.startRecording(
        lessonId: 'lesson-1',
        targetText: 'अ',
      );

      expect(session.isRecording, isTrue);
      expect(session.practiceCount, 1);
      expect(session.feedback, 'Great effort!');
    });

    test('stops recording and stores a completed feedback state', () async {
      final controller = PronunciationPracticeController(
        recordingService: FakeRecordingService(),
        feedbackProvider: FakeFeedbackProvider(),
        sessionRepository: FakePracticeSessionRepository(),
      );

      await controller.startRecording(lessonId: 'lesson-1', targetText: 'अ');
      final session = await controller.stopRecording(
        lessonId: 'lesson-1',
        targetText: 'अ',
      );

      expect(session.hasRecording, isTrue);
      expect(session.recordingDurationSeconds, 3);
      expect(session.feedback, 'Nice speaking!');
    });

    test('replays the current recording without losing the session state', () async {
      final controller = PronunciationPracticeController(
        recordingService: FakeRecordingService(),
        feedbackProvider: FakeFeedbackProvider(),
        sessionRepository: FakePracticeSessionRepository(),
      );

      await controller.startRecording(lessonId: 'lesson-1', targetText: 'अ');
      await controller.stopRecording(lessonId: 'lesson-1', targetText: 'अ');
      final session = await controller.playbackRecording();

      expect(session.hasRecording, isTrue);
      expect(session.hasPlayback, isTrue);
    });

    test('retry resets the current recording so the child can practice again', () async {
      final controller = PronunciationPracticeController(
        recordingService: FakeRecordingService(),
        feedbackProvider: FakeFeedbackProvider(),
        sessionRepository: FakePracticeSessionRepository(),
      );

      await controller.startRecording(lessonId: 'lesson-1', targetText: 'अ');
      await controller.stopRecording(lessonId: 'lesson-1', targetText: 'अ');
      final session = await controller.retryPractice(
        lessonId: 'lesson-1',
        targetText: 'अ',
      );

      expect(session.hasRecording, isFalse);
      expect(session.practiceCount, 2);
      expect(session.feedback, 'Great effort!');
    });

    test('completes the practice and persists progress for the lesson', () async {
      final repository = FakePracticeSessionRepository();
      final controller = PronunciationPracticeController(
        recordingService: FakeRecordingService(),
        feedbackProvider: FakeFeedbackProvider(),
        sessionRepository: repository,
      );

      await controller.startRecording(lessonId: 'lesson-1', targetText: 'अ');
      await controller.stopRecording(lessonId: 'lesson-1', targetText: 'अ');
      final session = await controller.completePractice(
        lessonId: 'lesson-1',
        targetText: 'अ',
      );

      expect(session.completed, isTrue);
      final savedSessions = await repository.getAllSessions();
      expect(savedSessions, isNotEmpty);
    });
  });
}
