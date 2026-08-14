import 'dart:io';
import '../domain/recording_service.dart';

abstract class RecordingBackend {
  Future<void> startRecording(String path);
  Future<String> stopRecording(String path);
  Future<void> playRecording(String path);
  Future<void> reset(String path);
}

class LocalAudioRecordingService implements RecordingService {
  LocalAudioRecordingService({RecordingBackend? backend}) : _backend = backend ?? _FileRecordingBackend();

  final RecordingBackend _backend;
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
    final path = '${Directory.current.path}/practice_recording.wav';
    _currentRecordingPath = path;
    _isRecording = true;
    _isPlaying = false;
    _hasRecording = false;
    _lastRecordingDurationSeconds = 0;
    await _backend.startRecording(path);
  }

  @override
  Future<String?> stopRecording() async {
    if (_currentRecordingPath == null) {
      return null;
    }

    final path = await _backend.stopRecording(_currentRecordingPath!);
    _isRecording = false;
    _hasRecording = true;
    _lastRecordingDurationSeconds = 3;
    _currentRecordingPath = path;
    return path;
  }

  @override
  Future<void> playRecording() async {
    if (_currentRecordingPath == null) {
      return;
    }

    _isPlaying = true;
    await _backend.playRecording(_currentRecordingPath!);
    _isPlaying = false;
  }

  @override
  Future<void> reset() async {
    if (_currentRecordingPath != null) {
      await _backend.reset(_currentRecordingPath!);
    }
    _isRecording = false;
    _hasRecording = false;
    _isPlaying = false;
    _currentRecordingPath = null;
    _lastRecordingDurationSeconds = 0;
  }
}

class _FileRecordingBackend implements RecordingBackend {
  @override
  Future<void> startRecording(String path) async {
    final file = File(path);
    await file.create(recursive: true);
    await file.writeAsString('placeholder-audio');
  }

  @override
  Future<String> stopRecording(String path) async {
    final file = File(path);
    if (!await file.exists()) {
      await file.create(recursive: true);
    }
    await file.writeAsString('placeholder-audio');
    return path;
  }

  @override
  Future<void> playRecording(String path) async {
    final file = File(path);
    if (!await file.exists()) {
      return;
    }
  }

  @override
  Future<void> reset(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
