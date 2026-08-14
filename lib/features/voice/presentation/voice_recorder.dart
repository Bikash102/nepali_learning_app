import 'package:flutter/material.dart';

class VoiceRecorder extends StatefulWidget {
  const VoiceRecorder({
    super.key,
    required this.targetText,
    required this.onRecord,
    required this.onStop,
    required this.onRetry,
  });

  final String targetText;
  final Future<void> Function() onRecord;
  final Future<void> Function() onStop;
  final Future<void> Function() onRetry;

  @override
  State<VoiceRecorder> createState() => _VoiceRecorderState();
}

class _VoiceRecorderState extends State<VoiceRecorder> {
  bool _isRecording = false;
  bool _hasRecording = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.mic, color: Colors.deepPurple),
                const SizedBox(width: 8),
                const Text(
                  'Voice Recorder',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('Record yourself saying ${widget.targetText}.', style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    if (_isRecording) {
                      await widget.onStop();
                    } else {
                      await widget.onRecord();
                    }
                    if (!mounted) return;
                    setState(() {
                      _isRecording = !_isRecording;
                    });
                  },
                  icon: Icon(_isRecording ? Icons.stop : Icons.mic),
                  label: Text(_isRecording ? 'Stop' : 'Record'),
                ),
                OutlinedButton.icon(
                  onPressed: _hasRecording ? () async {
                    await widget.onRetry();
                    if (!mounted) return;
                    setState(() {
                      _hasRecording = false;
                    });
                  } : null,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry'),
                ),
                OutlinedButton.icon(
                  onPressed: _hasRecording ? () async {
                    await widget.onStop();
                    if (!mounted) return;
                    setState(() {
                      _hasRecording = true;
                    });
                  } : null,
                  icon: const Icon(Icons.save),
                  label: const Text('Complete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
