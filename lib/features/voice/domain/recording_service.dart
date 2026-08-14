abstract class RecordingService {
  bool get isRecording;
  bool get hasRecording;
  bool get isPlaying;
  String? get currentRecordingPath;
  int get lastRecordingDurationSeconds;

  Future<void> startRecording();
  Future<String?> stopRecording();
  Future<void> playRecording();
  Future<void> reset();
}
