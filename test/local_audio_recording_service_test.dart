import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/voice/data/local_audio_recording_service.dart';

class FakeRecordingBackend implements RecordingBackend {
  bool started = false;
  bool stopped = false;
  bool played = false;
  String? lastPath;

  @override
  Future<void> startRecording(String path) async {
    started = true;
    lastPath = path;
  }

  @override
  Future<String> stopRecording(String path) async {
    stopped = true;
    return path;
  }

  @override
  Future<void> playRecording(String path) async {
    played = true;
    lastPath = path;
  }

  @override
  Future<void> reset(String path) async {
    lastPath = path;
  }
}

void main() {
  test('records a local audio file path and exposes it after stopping', () async {
    final backend = FakeRecordingBackend();
    final service = LocalAudioRecordingService(backend: backend);

    await service.startRecording();
    final path = await service.stopRecording();

    expect(backend.started, isTrue);
    expect(path, isNotNull);
    expect(service.hasRecording, isTrue);
    expect(service.currentRecordingPath, path);
    expect(service.lastRecordingDurationSeconds, greaterThanOrEqualTo(0));
  });

  test('plays the latest recording and clears state on reset', () async {
    final backend = FakeRecordingBackend();
    final service = LocalAudioRecordingService(backend: backend);

    await service.startRecording();
    await service.stopRecording();
    await service.playRecording();
    await service.reset();

    expect(backend.played, isTrue);
    expect(service.hasRecording, isFalse);
    expect(service.currentRecordingPath, isNull);
  });
}
