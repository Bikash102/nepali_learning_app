class LetterContent {
  const LetterContent({
    required this.id,
    required this.character,
    required this.romanization,
    required this.audio,
    required this.exampleWord,
    required this.image,
    required this.difficulty,
    this.status = 'draft',
    this.originalNepali = '',
    this.translatedMeaning = '',
    this.audioLanguage = 'ne',
    this.culturalExplanation = '',
    this.languageVersion = 'ne',
  });

  final String id;
  final String character;
  final String romanization;
  final String audio;
  final String exampleWord;
  final String image;
  final String difficulty;
  final String status;
  final String originalNepali;
  final String translatedMeaning;
  final String audioLanguage;
  final String culturalExplanation;
  final String languageVersion;
}

class WordContent {
  const WordContent({
    required this.id,
    required this.nepaliWord,
    required this.romanization,
    required this.englishMeaning,
    required this.image,
    required this.audio,
    required this.category,
    this.status = 'draft',
    this.originalNepali = '',
    this.translatedMeaning = '',
    this.audioLanguage = 'ne',
    this.culturalExplanation = '',
    this.languageVersion = 'ne',
  });

  final String id;
  final String nepaliWord;
  final String romanization;
  final String englishMeaning;
  final String image;
  final String audio;
  final String category;
  final String status;
  final String originalNepali;
  final String translatedMeaning;
  final String audioLanguage;
  final String culturalExplanation;
  final String languageVersion;
}

class LessonContentDraft {
  const LessonContentDraft({
    required this.id,
    required this.title,
    required this.level,
    required this.activities,
    required this.rewards,
    required this.prerequisites,
    required this.status,
    required this.version,
    this.objectives = const [],
    this.vocabulary = const [],
    this.romanization = '',
    this.englishMeaning = '',
    this.images = const [],
    this.audio = const [],
    this.tracingActivity = false,
    this.speakingPractice = false,
    this.flashCards = false,
    this.miniGame = false,
    this.quiz = false,
    this.reviewActivity = false,
    this.reward = '',
    this.quizReference = '',
    this.translations = const {},
    this.originalNepali = '',
    this.translatedMeaning = '',
    this.audioLanguage = 'ne',
    this.culturalExplanation = '',
    this.languageVersion = 'ne',
    this.translationStatus = 'draft',
  });

  final String id;
  final String title;
  final String level;
  final List<String> activities;
  final List<String> rewards;
  final List<String> prerequisites;
  final String status;
  final String version;
  final List<String> objectives;
  final List<String> vocabulary;
  final String romanization;
  final String englishMeaning;
  final List<String> images;
  final List<String> audio;
  final bool tracingActivity;
  final bool speakingPractice;
  final bool flashCards;
  final bool miniGame;
  final bool quiz;
  final bool reviewActivity;
  final String reward;
  final String quizReference;
  final Map<String, String> translations;
  final String originalNepali;
  final String translatedMeaning;
  final String audioLanguage;
  final String culturalExplanation;
  final String languageVersion;
  final String translationStatus;
}

class StoryContent {
  const StoryContent({
    required this.id,
    required this.title,
    required this.text,
    required this.audio,
    required this.characters,
    required this.vocabulary,
    this.status = 'draft',
  });

  final String id;
  final String title;
  final String text;
  final String audio;
  final List<String> characters;
  final List<String> vocabulary;
  final String status;
}

class CultureContent {
  const CultureContent({
    required this.id,
    required this.category,
    required this.description,
    required this.images,
    required this.audio,
    this.status = 'draft',
  });

  final String id;
  final String category;
  final String description;
  final List<String> images;
  final String audio;
  final String status;
}

class ContentValidationIssue {
  const ContentValidationIssue({required this.code, required this.message});

  final String code;
  final String message;
}

class ContentWorkflowState {
  const ContentWorkflowState({required this.status, required this.version, required this.releaseDate});

  final String status;
  final String version;
  final DateTime releaseDate;
}

class ContentPublishingReport {
  const ContentPublishingReport({
    required this.isPublishable,
    required this.qualityScore,
    required this.checklist,
    required this.issues,
    required this.assetWarnings,
    required this.localizationSupport,
  });

  final bool isPublishable;
  final int qualityScore;
  final List<String> checklist;
  final List<ContentValidationIssue> issues;
  final List<String> assetWarnings;
  final ContentLocalizationSupport localizationSupport;
}

class ContentLocalizationSupport {
  const ContentLocalizationSupport({
    required this.supportedLocales,
    required this.defaultLocale,
    required this.localeCoverage,
  });

  final List<String> supportedLocales;
  final String defaultLocale;
  final Map<String, bool> localeCoverage;
}
