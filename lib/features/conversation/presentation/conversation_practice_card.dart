import 'package:flutter/material.dart';
import '../data/offline_conversation_engine.dart';
import '../domain/conversation.dart';

class ConversationPracticeCard extends StatefulWidget {
  const ConversationPracticeCard({super.key, required this.conversation});

  final Conversation conversation;

  @override
  State<ConversationPracticeCard> createState() => _ConversationPracticeCardState();
}

class _ConversationPracticeCardState extends State<ConversationPracticeCard> {
  final OfflineConversationEngine _engine = OfflineConversationEngine();
  final TextEditingController _controller = TextEditingController();
  String? _feedback;
  double _score = 0;
  int _attempts = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final firstDialogue = widget.conversation.dialogues.first;
    final rewardChip = widget.conversation.reward;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.conversation.title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Chip(label: Text(rewardChip)),
              ],
            ),
            const SizedBox(height: 8),
            Text(widget.conversation.description),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Listen: ${firstDialogue.text}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Meaning: ${firstDialogue.meaning}'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text('Repeat and respond:'),
            const SizedBox(height: 8),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Your answer',
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: widget.conversation.vocabulary.map((word) => Chip(label: Text(word))).toList(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    setState(() {
                      _attempts += 1;
                    });
                    final result = await _engine.evaluate(
                      expectedAnswer: firstDialogue.text,
                      childAnswer: _controller.text,
                      attempts: _attempts,
                    );
                    if (!mounted) return;
                    setState(() {
                      _feedback = result.feedback;
                      _score = result.score;
                    });
                  },
                  child: const Text('Check answer'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _controller.clear();
                      _feedback = 'Try again with a new answer.';
                    });
                  },
                  child: const Text('Try again'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_feedback != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$_feedback • Score: ${(_score * 100).round()}%',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text('Attempts: $_attempts'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
