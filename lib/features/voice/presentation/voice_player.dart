import 'package:flutter/material.dart';

class VoicePlayer extends StatefulWidget {
  const VoicePlayer({super.key, required this.targetText, required this.onPlay});

  final String targetText;
  final Future<void> Function() onPlay;

  @override
  State<VoicePlayer> createState() => _VoicePlayerState();
}

class _VoicePlayerState extends State<VoicePlayer> {
  String _speedLabel = 'Normal speed';
  bool _isPlaying = false;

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
                const Icon(Icons.volume_up, color: Colors.deepPurple),
                const SizedBox(width: 8),
                const Text(
                  'Voice Player',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('Hear the pronunciation of ${widget.targetText}.', style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: () async {
                    if (_isPlaying) return;
                    setState(() {
                      _isPlaying = true;
                    });
                    await widget.onPlay();
                    if (!mounted) return;
                    setState(() {
                      _isPlaying = false;
                    });
                  },
                  icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                  label: Text(_isPlaying ? 'Playing' : 'Play'),
                ),
                ElevatedButton.icon(
                  onPressed: () async {
                    if (_isPlaying) return;
                    setState(() {
                      _isPlaying = true;
                    });
                    await widget.onPlay();
                    if (!mounted) return;
                    setState(() {
                      _isPlaying = false;
                    });
                  },
                  icon: const Icon(Icons.replay),
                  label: const Text('Replay'),
                ),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _speedLabel = _speedLabel == 'Slow speed' ? 'Normal speed' : 'Slow speed';
                    });
                  },
                  child: Text(_speedLabel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

}
