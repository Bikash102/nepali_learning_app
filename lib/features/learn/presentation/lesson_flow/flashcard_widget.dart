import 'package:flutter/material.dart';

class FlashCardWidget extends StatefulWidget {
  const FlashCardWidget({
    super.key,
    required this.character,
    required this.romanization,
    required this.meaning,
    required this.exampleWord,
    required this.onAudioPlay,
  });

  final String character;
  final String romanization;
  final String meaning;
  final String exampleWord;
  final VoidCallback onAudioPlay;

  @override
  State<FlashCardWidget> createState() => _FlashCardWidgetState();
}

class _FlashCardWidgetState extends State<FlashCardWidget> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _showBack = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 350), vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleCard() {
    setState(() {
      _showBack = !_showBack;
      if (_showBack) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: _toggleCard,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final angle = _controller.value * 3.14159;
              final isFront = angle < 1.57;
              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(angle),
                child: Container(
                  height: 260,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.deepPurple.shade100),
                  ),
                  child: Center(
                    child: isFront
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(widget.character, style: const TextStyle(fontSize: 88, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 12),
                              Text(widget.romanization.isNotEmpty ? widget.romanization : 'Pronunciation', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 8),
                              Text(widget.meaning, textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
                              const SizedBox(height: 8),
                              const Text('Tap to flip', style: TextStyle(color: Colors.black54)),
                            ],
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(widget.romanization, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(widget.meaning, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
                              const SizedBox(height: 8),
                              Text('Example: ${widget.exampleWord}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                            ],
                          ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: widget.onAudioPlay,
                icon: const Icon(Icons.volume_up),
                label: const Text('Replay sound'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: _toggleCard,
                child: const Text('Flip card'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
