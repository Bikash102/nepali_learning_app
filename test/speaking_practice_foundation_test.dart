import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/voice/application/pronunciation_feedback_provider_factory.dart';
import 'package:nepali_learning_app/features/voice/application/speaking_practice_progress_service.dart';
import 'package:nepali_learning_app/features/voice/data/local_audio_recording_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('recording start and stop updates the recording state', () async {
    final service = LocalAudioRecordingService();

    await service.startRecording();
    expect(service.isRecording, isTrue);

    await service.stopRecording();
    expect(service.hasRecording, isTrue);
    expect(service.lastRecordingDurationSeconds, greaterThan(0));
  });

  test('feedback providers switch cleanly for different modes', () {
    final local = PronunciationFeedbackProviderFactory.create(
      PronunciationFeedbackProviderType.localRuleBased,
    );
    final speech = PronunciationFeedbackProviderFactory.create(
      PronunciationFeedbackProviderType.speechToText,
    );
    final ai = PronunciationFeedbackProviderFactory.create(
      PronunciationFeedbackProviderType.aiScoring,
    );

    final localFeedback = local.getFeedback(
      hasRecording: true,
      isRetry: false,
      practiceCount: 1,
      recordingDurationSeconds: 3,
    );
    final speechFeedback = speech.getFeedback(
      hasRecording: true,
      isRetry: false,
      practiceCount: 2,
      recordingDurationSeconds: 4,
    );
    final aiFeedback = ai.getFeedback(
      hasRecording: true,
      isRetry: false,
      practiceCount: 3,
      recordingDurationSeconds: 5,
    );

    expect(localFeedback, contains('Good'));
    expect(speechFeedback, contains('Listening'));
    expect(aiFeedback, contains('AI'));
  });

  test('progress service tracks attempts, completed practice, and difficult sounds', () async {
    final service = SpeakingPracticeProgressService();

    final snapshot = await service.recordPracticeAttempt(
      targetText: 'ख',
      completed: true,
      difficulty: 'challenging',
    );

    expect(snapshot.speakingAttempts, 1);
    expect(snapshot.practiceCompleted, 1);
    expect(snapshot.favoriteDifficultSounds, contains('ख'));
    expect(snapshot.improvementScore, greaterThan(0));
  });
}
