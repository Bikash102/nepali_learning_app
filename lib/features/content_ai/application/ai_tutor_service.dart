import '../domain/ai_tutor_models.dart';

class AiTutorService {
  const AiTutorService();

  TutorPersona buildPersona(String ageGroup) {
    return TutorPersona(
      name: 'Saru',
      personality: const ['kind', 'patient', 'friendly', 'encouraging'],
      encouragementStyle: ageGroup == '3-4' ? 'gentle and playful' : 'warm and motivating',
      ageAppropriateTone: true,
    );
  }

  TutorResponse respondToChild(TutorContext context, String childInput) {
    final persona = buildPersona(context.ageGroup);
    final normalized = childInput.trim().toLowerCase();

    final turns = <TutorTurn>[
      TutorTurn(
        role: 'assistant',
        message: _buildGreeting(persona, context),
        safetyLevel: 'safe',
        nextAction: 'continue',
      ),
    ];

    if (normalized.contains('namaste') || normalized.contains('hello')) {
      turns.add(
        TutorTurn(
          role: 'assistant',
          message: 'नमस्ते! हामी आज एउटा नयाँ सिकाइको कदममा छौं।',
          safetyLevel: 'safe',
          nextAction: 'practice',
        ),
      );
    } else if (normalized.contains('help')) {
      turns.add(
        TutorTurn(
          role: 'assistant',
          message: 'तिमीले चाहेको बस्तु सजिलै सिक्न सक्छौ। म तिमीलाई चरणबद्ध रूपमा मद्दत गर्छु।',
          safetyLevel: 'safe',
          nextAction: 'guide',
        ),
      );
    } else {
      turns.add(
        TutorTurn(
          role: 'assistant',
          message: 'धेरै राम्रो! तिमीले प्रयास गर्यौ। अब हामी एउटा छोटो अभ्यास गर्न सक्छौं।',
          safetyLevel: 'safe',
          nextAction: 'quiz',
        ),
      );
    }

    return TutorResponse(
      turns: turns,
      suggestions: _buildSuggestions(context),
      nextLessonHint: _buildNextLessonHint(context),
      shouldEscalate: false,
    );
  }

  String _buildGreeting(TutorPersona persona, TutorContext context) {
    return '${persona.name}: ${persona.encouragementStyle} and ${context.skillLevel == 'beginner' ? 'easy' : 'steady'} guidance for your ${context.ageGroup} learning journey.';
  }

  List<String> _buildSuggestions(TutorContext context) {
    final base = <String>['Try a short practice', 'Say one new word aloud', 'Celebrate your effort'];
    if (context.isOffline) {
      base.add('Use the offline lesson and audio');
    }
    return base;
  }

  String _buildNextLessonHint(TutorContext context) {
    if (context.currentLessonId.contains('vowel')) {
      return 'Try the next letter sound and say it slowly.';
    }
    if (context.currentLessonId.contains('word')) {
      return 'Try a related word family and repeat it three times.';
    }
    return 'Continue with a short review and a cheerful quiz.';
  }
}
