import 'package:flutter/material.dart';
import '../application/ai_tutor_service.dart';
import '../domain/ai_tutor_models.dart';

class AiTutorScreen extends StatefulWidget {
  const AiTutorScreen({super.key});

  @override
  State<AiTutorScreen> createState() => _AiTutorScreenState();
}

class _AiTutorScreenState extends State<AiTutorScreen> {
  final AiTutorService _service = const AiTutorService();
  final TextEditingController _controller = TextEditingController();
  TutorResponse? _response;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Tutor')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Meet Saru, your kind learning companion', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Saru helps with letters, words, conversations, pronunciation, stories, and culture in a child-safe way.'),
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Try: नमस्ते, help, or tell me about a letter',
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _askTutor,
                child: const Text('Ask Saru'),
              ),
              const SizedBox(height: 16),
              if (_response != null) ...[
                const Text('Response', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ..._response!.turns.map((turn) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          title: Text(turn.message),
                          subtitle: Text('Safety: ${turn.safetyLevel} • Next: ${turn.nextAction}'),
                        ),
                      ),
                    )),
                const SizedBox(height: 12),
                const Text('Suggestions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ..._response!.suggestions.map((suggestion) => Text('• $suggestion')),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _askTutor() {
    final context = TutorContext(
      ageGroup: '5-6',
      skillLevel: 'beginner',
      learningPace: 'steady',
      interests: const ['letters', 'animals'],
      previousMistakes: const ['pronunciation'],
      currentLessonId: 'vowel-a',
      isOffline: false,
    );

    setState(() {
      _response = _service.respondToChild(context, _controller.text);
    });
  }
}
