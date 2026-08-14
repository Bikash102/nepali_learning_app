class AiConversationTurn {
  const AiConversationTurn({
    required this.role,
    required this.message,
    required this.language,
  });

  final String role;
  final String message;
  final String language;
}

class AiLearningProfile {
  const AiLearningProfile({
    required this.level,
    required this.knownVocabulary,
    required this.struggles,
    required this.preferredLanguage,
    required this.ageGroup,
  });

  final String level;
  final List<String> knownVocabulary;
  final List<String> struggles;
  final String preferredLanguage;
  final String ageGroup;
}

class AiResponseEnvelope {
  const AiResponseEnvelope({
    required this.message,
    required this.safetyStatus,
    required this.offlineFallback,
  });

  final String message;
  final String safetyStatus;
  final bool offlineFallback;
}

class AiFoundationService {
  const AiFoundationService();

  AiResponseEnvelope respondToConversation({
    required String prompt,
    required AiLearningProfile profile,
    required List<AiConversationTurn> history,
  }) {
    final lowered = prompt.toLowerCase();
    if (lowered.contains('dashain')) {
      return const AiResponseEnvelope(
        message: 'Dashain is a joyful Nepali festival about family, blessings, and togetherness.',
        safetyStatus: 'safe',
        offlineFallback: false,
      );
    }
    if (lowered.contains('pronunciation') || lowered.contains('say')) {
      return const AiResponseEnvelope(
        message: 'Let’s practice slowly. Say the sound again and I will guide you kindly.',
        safetyStatus: 'safe',
        offlineFallback: false,
      );
    }
    return AiResponseEnvelope(
      message: 'I can help with greetings, family talk, school words, and simple Nepali practice for ${profile.ageGroup}.',
      safetyStatus: 'safe',
      offlineFallback: true,
    );
  }

  AiResponseEnvelope generatePronunciationFeedback({required String word, required double confidence}) {
    if (confidence < 0.5) {
      return AiResponseEnvelope(
        message: 'You are trying bravely. Let’s practice that word one more time.',
        safetyStatus: 'safe',
        offlineFallback: true,
      );
    }
    return const AiResponseEnvelope(
      message: 'Great job! Your pronunciation is getting stronger.',
      safetyStatus: 'safe',
      offlineFallback: false,
    );
  }

  AiResponseEnvelope recommendNextStep({required AiLearningProfile profile}) {
    if (profile.struggles.contains('मात्रा')) {
      return const AiResponseEnvelope(
        message: 'Try one short review on मात्रा and then practice a simple word.',
        safetyStatus: 'safe',
        offlineFallback: true,
      );
    }
    return const AiResponseEnvelope(
      message: 'You are ready for a new lesson and a short game.',
      safetyStatus: 'safe',
      offlineFallback: true,
    );
  }

  String buildStoryPrompt({required String level, required List<String> knownVocabulary, required String theme}) {
    return 'Create a child-friendly Nepali story at $level level using ${knownVocabulary.join(', ')} and the theme $theme.';
  }

  String buildQuizPrompt({required String lesson, required List<String> weakAreas}) {
    return 'Create a quiz for $lesson focused on the weak areas ${weakAreas.join(', ')}.';
  }
}
