import 'package:flutter/material.dart';

class SentenceBuilderWidget extends StatefulWidget {
  const SentenceBuilderWidget({super.key, required this.words, required this.answer, required this.onComplete});

  final List<String> words;
  final String answer;
  final ValueChanged<bool> onComplete;

  @override
  State<SentenceBuilderWidget> createState() => _SentenceBuilderWidgetState();
}

class _SentenceBuilderWidgetState extends State<SentenceBuilderWidget> {
  final List<String> _selected = <String>[];
  bool _isCorrect = false;

  void _selectWord(String word) {
    if (_isCorrect) return;
    setState(() {
      _selected.add(word);
      if (_selected.join(' ') == widget.answer) {
        _isCorrect = true;
        widget.onComplete(true);
      }
    });
  }

  void _reset() {
    setState(() {
      _selected.clear();
      _isCorrect = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.words.map((word) => GestureDetector(
            onTap: () => _selectWord(word),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(word),
            ),
          )).toList(),
        ),
        const SizedBox(height: 12),
        Text(_isCorrect ? 'Great sentence!' : 'Arrange the words to make the sentence.'),
        const SizedBox(height: 8),
        Text(_selected.join(' ')),
        const SizedBox(height: 8),
        ElevatedButton(onPressed: _reset, child: const Text('Reset')),
      ],
    );
  }
}
