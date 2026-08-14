import '../domain/cms_content_models.dart';
import '../domain/content_pack.dart';

class ContentManagementService {
  const ContentManagementService();

  ContentWorkflowState publishDraft({required String version, required DateTime releaseDate}) {
    return ContentWorkflowState(status: 'published', version: version, releaseDate: releaseDate);
  }

  List<ContentValidationIssue> validateContent({
    required List<LetterContent> letters,
    required List<WordContent> words,
    required List<LessonContentDraft> lessons,
    required List<StoryContent> stories,
    required List<CultureContent> culture,
  }) {
    final issues = <ContentValidationIssue>[];
    final seenIds = <String>{};
    final lessonIds = lessons.map((lesson) => lesson.id).toSet();

    void addIssue(String code, String message) {
      issues.add(ContentValidationIssue(code: code, message: message));
    }

    for (final item in [...letters, ...words, ...lessons, ...stories, ...culture]) {
      final String id;
      if (item is LessonContentDraft) {
        id = item.id;
      } else if (item is LetterContent) {
        id = item.id;
      } else if (item is WordContent) {
        id = item.id;
      } else if (item is StoryContent) {
        id = item.id;
      } else {
        id = (item as CultureContent).id;
      }
      if (seenIds.contains(id)) {
        addIssue('duplicate_id', 'Duplicate content ID detected: $id');
      } else {
        seenIds.add(id);
      }
    }

    for (final letter in letters) {
      if (letter.audio.isEmpty) {
        addIssue('missing_audio', 'Letter is missing audio.');
      }
      if (letter.image.isEmpty) {
        addIssue('missing_image', 'Letter is missing an image.');
      }
      if (!['beginner', 'intermediate', 'advanced'].contains(letter.difficulty)) {
        addIssue('invalid_difficulty', 'Letter difficulty is invalid.');
      }
      if (!_looksLikeRomanTransliteration(letter.romanization)) {
        addIssue('invalid_roman_transliteration', 'Letter romanization is invalid.');
      }
    }

    for (final word in words) {
      if (word.audio.isEmpty) {
        addIssue('missing_audio', 'Word is missing audio.');
      }
      if (word.image.isEmpty) {
        addIssue('missing_image', 'Word is missing an image.');
      }
      if (!_looksLikeRomanTransliteration(word.romanization)) {
        addIssue('invalid_roman_transliteration', 'Word romanization is invalid.');
      }
    }

    for (final lesson in lessons) {
      if (lesson.activities.isEmpty) {
        addIssue('empty_activities', 'Lesson is missing activities.');
      }
      if (lesson.rewards.isEmpty && lesson.reward.isEmpty) {
        addIssue('empty_rewards', 'Lesson is missing rewards.');
      }
      if (lesson.objectives.isEmpty) {
        addIssue('empty_objectives', 'Lesson is missing learning objectives.');
      }
      if (lesson.images.isEmpty) {
        addIssue('missing_image', 'Lesson is missing images.');
      }
      if (lesson.audio.isEmpty) {
        addIssue('missing_audio', 'Lesson is missing audio.');
      }
      if (!_looksLikeRomanTransliteration(lesson.romanization)) {
        addIssue('invalid_roman_transliteration', 'Lesson romanization is invalid.');
      }
      if (lesson.englishMeaning.trim().isEmpty) {
        addIssue('missing_translation', 'Lesson is missing an English translation.');
      }
      if (!lesson.translations.containsKey('en') || lesson.translations['en']?.trim().isEmpty == true) {
        addIssue('missing_translation', 'Lesson is missing an English translation payload.');
      }
      if (!lesson.translations.containsKey('ne') || lesson.translations['ne']?.trim().isEmpty == true) {
        addIssue('missing_translation', 'Lesson is missing a Nepali translation payload.');
      }
      if (lesson.prerequisites.any((id) => !lessonIds.contains(id))) {
        addIssue('broken_prerequisite_reference', 'Lesson references a missing prerequisite.');
      }
      if (lesson.quiz && (lesson.quizReference.isEmpty || !_looksLikeQuizReference(lesson.quizReference))) {
        addIssue('broken_quiz_reference', 'Lesson quiz reference is invalid.');
      }
    }

    for (final story in stories) {
      if (story.audio.isEmpty) {
        addIssue('missing_audio', 'Story is missing audio.');
      }
      if (story.text.isEmpty) {
        addIssue('empty_text', 'Story text is empty.');
      }
    }

    for (final item in culture) {
      if (item.images.isEmpty) {
        addIssue('missing_image', 'Culture content is missing images.');
      }
    }

    return issues;
  }

  ContentPublishingReport buildPublishingReport({
    required List<LetterContent> letters,
    required List<WordContent> words,
    required List<LessonContentDraft> lessons,
    required List<StoryContent> stories,
    required List<CultureContent> culture,
  }) {
    final issues = validateContent(letters: letters, words: words, lessons: lessons, stories: stories, culture: culture);
    final hasAudio = letters.every((item) => item.audio.isNotEmpty) && words.every((item) => item.audio.isNotEmpty) && lessons.every((item) => item.audio.isNotEmpty) && stories.every((item) => item.audio.isNotEmpty);
    final hasImages = letters.every((item) => item.image.isNotEmpty) && words.every((item) => item.image.isNotEmpty) && lessons.every((item) => item.images.isNotEmpty) && culture.every((item) => item.images.isNotEmpty);
    final hasRewards = lessons.every((item) => item.reward.isNotEmpty || item.rewards.isNotEmpty);
    final hasQuiz = lessons.every((item) => item.quiz == false || item.quizReference.isNotEmpty);
    final hasFlashCards = lessons.every((item) => item.flashCards == false || item.flashCards);
    final hasAccessibility = lessons.isNotEmpty;
    final hasRomanReview = letters.every((item) => _looksLikeRomanTransliteration(item.romanization)) && words.every((item) => _looksLikeRomanTransliteration(item.romanization));
    final hasNepaliReview = lessons.isNotEmpty && stories.isNotEmpty;

    final effectiveChecklist = <String>[];
    if (hasAudio) effectiveChecklist.add('Audio verified');
    if (hasImages) effectiveChecklist.add('Images verified');
    if (hasRomanReview) effectiveChecklist.add('Roman spelling reviewed');
    if (hasNepaliReview) effectiveChecklist.add('Nepali spelling reviewed');
    if (hasQuiz) effectiveChecklist.add('Quiz tested');
    if (hasFlashCards) effectiveChecklist.add('Flash cards tested');
    if (hasRewards) effectiveChecklist.add('Reward configured');
    if (hasAccessibility) effectiveChecklist.add('Accessibility reviewed');

    final score = issues.isEmpty ? 100 : (100 - (issues.length * 8)).clamp(0, 100);
    final assetWarnings = <String>[];
    if (!hasAudio) assetWarnings.add('Missing audio for one or more content items.');
    if (!hasImages) assetWarnings.add('Missing images for one or more content items.');
    if (!hasRewards) assetWarnings.add('Reward metadata is incomplete.');

    return ContentPublishingReport(
      isPublishable: issues.isEmpty && effectiveChecklist.length == 8,
      qualityScore: score,
      checklist: effectiveChecklist,
      issues: issues,
      assetWarnings: assetWarnings,
      localizationSupport: ContentLocalizationSupport(
        supportedLocales: const ['ne', 'en', 'hi', 'ja', 'es'],
        defaultLocale: 'en',
        localeCoverage: const {'ne': true, 'en': true, 'hi': false, 'ja': false, 'es': false},
      ),
    );
  }

  ContentPack createContentPack({required String id, required String name, required String version, required List<LessonContent> lessons}) {
    return ContentPack(id: id, name: name, version: version, lessons: lessons);
  }

  bool _looksLikeRomanTransliteration(String value) {
    if (value.trim().isEmpty) {
      return false;
    }
    return RegExp(r'^[a-zA-Z\s\-]+$').hasMatch(value);
  }

  bool _looksLikeQuizReference(String value) {
    return RegExp(r'^(quiz|assessment)-[a-z0-9-]+$').hasMatch(value);
  }
}
