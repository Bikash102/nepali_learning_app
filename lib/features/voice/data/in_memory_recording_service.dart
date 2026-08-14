import '../domain/recording_service.dart';

class InMemoryRecordingService implements RecordingService {
  bool _isRecording = false;
  bool _hasRecording = false;
  bool _isPlaying = false;
  String? _currentRecordingPath;
  int _lastRecordingDurationSeconds = 0;

  @override
  bool get isRecording => _isRecording;

  @override
  bool get hasRecording => _hasRecording;

  @override
  bool get isPlaying => _isPlaying;

  @override
  String? get currentRecordingPath => _currentRecordingPath;

  @override
  int get lastRecordingDurationSeconds => _lastRecordingDurationSeconds;

  @override
  Future<void> startRecording() async {
    _isRecording = true;
    _isPlaying = false;
    _lastRecordingDurationSeconds = 0;
  }

  @override
  Future<String?> stopRecording() async {
    _isRecording = false;
    _hasRecording = true;
    _lastRecordingDurationSeconds = 3;
    _currentRecordingPath = 'practice_recording.wav';
    return _currentRecordingPath;
  }

  @override
  Future<void> playRecording() async {
    if (!_hasRecording) {
      return;
    }
    _isPlaying = true;
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _isPlaying = false;
  }

  @override
  Future<void> reset() async {
    _isRecording = false;
    _hasRecording = false;
    _isPlaying = false;
    _currentRecordingPath = null;
    _lastRecordingDurationSeconds = 0;
  }
}
