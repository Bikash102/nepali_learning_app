class SupportedLocale {
  const SupportedLocale({
    required this.code,
    required this.displayName,
    required this.nativeName,
    required this.isEnabled,
  });

  final String code;
  final String displayName;
  final String nativeName;
  final bool isEnabled;
}

class LearnerProfileLocale {
  const LearnerProfileLocale({
    required this.interfaceLanguage,
    required this.learningLanguage,
    required this.romanizationPreference,
    required this.audioLanguage,
    required this.learnerType,
  });

  final String interfaceLanguage;
  final String learningLanguage;
  final String romanizationPreference;
  final String audioLanguage;
  final String learnerType;
}

class LocalizationService {
  const LocalizationService();

  List<SupportedLocale> supportedLocales() {
    return const [
      SupportedLocale(code: 'ne', displayName: 'Nepali', nativeName: 'नेपाली', isEnabled: true),
      SupportedLocale(code: 'en', displayName: 'English', nativeName: 'English', isEnabled: true),
      SupportedLocale(code: 'hi', displayName: 'Hindi', nativeName: 'हिन्दी', isEnabled: false),
      SupportedLocale(code: 'ja', displayName: 'Japanese', nativeName: '日本語', isEnabled: false),
      SupportedLocale(code: 'es', displayName: 'Spanish', nativeName: 'Español', isEnabled: false),
      SupportedLocale(code: 'fr', displayName: 'French', nativeName: 'Français', isEnabled: false),
      SupportedLocale(code: 'de', displayName: 'German', nativeName: 'Deutsch', isEnabled: false),
      SupportedLocale(code: 'zh', displayName: 'Chinese', nativeName: '中文', isEnabled: false),
    ];
  }

  LearnerProfileLocale defaultProfile() {
    return const LearnerProfileLocale(
      interfaceLanguage: 'en',
      learningLanguage: 'ne',
      romanizationPreference: 'roman',
      audioLanguage: 'ne',
      learnerType: 'native-nepali',
    );
  }

  String resolveMeaning({required String originalNepali, required String translatedMeaning, required String locale}) {
    if (locale == 'ne') {
      return originalNepali;
    }
    if (translatedMeaning.trim().isEmpty) {
      return originalNepali;
    }
    return translatedMeaning;
  }

  String buildTutorExplanation({required String locale, required String lessonTopic}) {
    if (locale == 'en') {
      return 'Explain $lessonTopic in English while keeping Nepali as the foundation.';
    }
    return 'नेपालीमा $lessonTopic को सरल व्याख्या दिनुहोस्।';
  }
}
