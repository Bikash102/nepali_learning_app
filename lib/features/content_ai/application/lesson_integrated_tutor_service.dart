import '../../learn/data/content_repository.dart';
import '../../learn/domain/lesson.dart';
import '../domain/ai_tutor_models.dart';

class LessonIntegratedTutorService {
  LessonIntegratedTutorService({ContentRepositoryContract? contentRepository})
      : _contentRepository = contentRepository ?? ContentRepository();

  final ContentRepositoryContract _contentRepository;

  TutorResponse respondWithLesson(TutorContext context, String childInput) {
    final lesson = _contentRepository.getLessonById(context.currentLessonId);
    if (lesson == null) {
      return const TutorResponse(
        turns: [
          TutorTurn(role: 'assistant', message: 'मलाई यो पाठ फेला पार्न सकिएन।', safetyLevel: 'safe', nextAction: 'review'),
        ],
        suggestions: ['Try another lesson'],
        nextLessonHint: 'Choose a lesson from the learning path.',
        shouldEscalate: false,
      );
    }

    final turns = <TutorTurn>[
      TutorTurn(
        role: 'assistant',
        message: 'आज हामी ${lesson.title} सिक्नेछौं।',
        safetyLevel: 'safe',
        nextAction: 'introduce_lesson',
      ),
      TutorTurn(
        role: 'assistant',
        message: 'यो पाठको उद्देश्य: ${lesson.description}',
        safetyLevel: 'safe',
        nextAction: 'explain_objective',
      ),
      TutorTurn(
        role: 'assistant',
        message: 'शब्द: ${lesson.words.isEmpty ? 'नयाँ शब्द' : lesson.words.join(', ')}',
        safetyLevel: 'safe',
        nextAction: 'practice_vocabulary',
      ),
      TutorTurn(
        role: 'assistant',
        message: 'अलि अभ्यास गरौं। तपाईंले ${lesson.romanization.isEmpty ? lesson.title : lesson.romanization} बोल्न सक्नुहुन्छ।',
        safetyLevel: 'safe',
        nextAction: 'speaking_practice',
      ),
      TutorTurn(
        role: 'assistant',
        message: 'अर्को चरण: क्विज र इनाम।',
        safetyLevel: 'safe',
        nextAction: 'quiz_reward',
      ),
    ];

    return TutorResponse(
      turns: turns,
      suggestions: _buildSuggestions(lesson),
      nextLessonHint: _buildNextLessonHint(lesson),
      shouldEscalate: false,
    );
  }

  List<String> _buildSuggestions(Lesson lesson) {
    return [
      'Listen to the audio',
      'Repeat the sound',
      'Try the quiz',
      'Review the word list',
      if (lesson.activities.contains('trace')) 'Trace the letter',
      if (lesson.activities.contains('speak')) 'Practice speaking',
    ];
  }

  String _buildNextLessonHint(Lesson lesson) {
    final nextLessonId = lesson.prerequisiteLessonId ?? lesson.id;
    return 'Continue with ${lesson.title} and then try the next related lesson: $nextLessonId';
  }
}
