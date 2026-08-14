import 'package:flutter/material.dart';
import '../application/lesson_integrated_tutor_service.dart';
import '../domain/ai_tutor_models.dart';

class LessonIntegratedTutorScreen extends StatefulWidget {
  const LessonIntegratedTutorScreen({super.key});

  @override
  State<LessonIntegratedTutorScreen> createState() => _LessonIntegratedTutorScreenState();
}

class _LessonIntegratedTutorScreenState extends State<LessonIntegratedTutorScreen> {
  final LessonIntegratedTutorService _service = LessonIntegratedTutorService();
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
      appBar: AppBar(title: const Text('Lesson Integrated Tutor')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Real lesson guidance', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('This tutor uses the lesson repository so the guidance is based on actual curriculum content.'),
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Ask about today\'s lesson'),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _askTutor,
                child: const Text('Teach me'),
              ),
              const SizedBox(height: 16),
              if (_response != null) ...[
                Text('Lesson response', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView(
                    children: _response!.turns.map((turn) => Card(
                      child: ListTile(
                        title: Text(turn.message),
                        subtitle: Text('Action: ${turn.nextAction}'),
                      ),
                    )).toList(),
                  ),
                ),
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
      interests: const ['letters'],
      previousMistakes: const ['pronunciation'],
      currentLessonId: 'vowel-a',
      isOffline: false,
    );

    setState(() {
      _response = _service.respondWithLesson(context, _controller.text);
    });
  }
}
