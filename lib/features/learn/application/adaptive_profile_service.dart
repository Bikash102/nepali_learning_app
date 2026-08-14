import '../domain/lesson.dart';
import '../domain/review_item.dart';
import '../domain/student_profile.dart';
import 'progress_use_case.dart';

class AdaptiveProfileService {
  AdaptiveProfileService({ProgressUseCase? progressUseCase})
      : progressUseCase = progressUseCase ?? ProgressUseCase();

  final ProgressUseCase progressUseCase;

  Future<StudentProfile> buildProfile({required List<Lesson> lessons}) async {
    final progressItems = await progressUseCase.getAllProgress();
    final completedLessons = progressItems.where((item) => item.completed).map((item) => item.lessonId).toList();
    final masteredLetters = <String>{'अ', 'आ'}.toList();
    final difficultLetters = <String>{}.toList();

    final vocabularyStrength = <String, double>{};
    for (final lesson in lessons) {
      final strength = completedLessons.contains(lesson.id) ? 0.85 : 0.45;
      vocabularyStrength[lesson.id] = strength;
    }

    final speakingProgress = <String, String>{};
    for (final lesson in lessons) {
      speakingProgress[lesson.id] = completedLessons.contains(lesson.id) ? 'mastered' : 'attempted';
    }

    final quizHistory = progressItems.where((item) => item.completed).map((_) => 0.8).toList();
    final practiceFrequency = <String, int>{};
    for (final lesson in lessons) {
      practiceFrequency[lesson.id] = completedLessons.contains(lesson.id) ? 3 : 1;
    }

    return StudentProfile(
      userId: 'child-user',
      currentLevel: completedLessons.length >= 3 ? 'Level 2' : 'Level 1',
      completedLessons: completedLessons,
      masteredLetters: masteredLetters,
      difficultLetters: difficultLetters,
      vocabularyStrength: vocabularyStrength,
      speakingProgress: speakingProgress,
      quizHistory: quizHistory,
      practiceFrequency: practiceFrequency,
    );
  }

  List<ReviewItem> buildReviewQueue(StudentProfile profile) {
    final items = <ReviewItem>[];

    for (final letter in profile.difficultLetters) {
      items.add(
        ReviewItem(
          id: 'review-$letter',
          lessonId: letter,
          reason: 'Needs more practice',
          priority: 3,
          nextReviewAt: DateTime.now().subtract(const Duration(days: 1)),
          kind: 'letter',
        ),
      );
    }

    if (profile.quizHistory.isNotEmpty && profile.quizHistory.last < 0.7) {
      items.add(
        ReviewItem(
          id: 'review-quiz',
          lessonId: 'quiz',
          reason: 'Previous mistakes',
          priority: 2,
          nextReviewAt: DateTime.now().subtract(const Duration(hours: 6)),
          kind: 'quiz',
        ),
      );
    }

    if (items.isEmpty) {
      items.add(
        ReviewItem(
          id: 'review-default',
          lessonId: 'vowel-a',
          reason: 'Spaced repetition reminder',
          priority: 1,
          nextReviewAt: DateTime.now().subtract(const Duration(hours: 2)),
          kind: 'review',
        ),
      );
    }

    return items;
  }

  RecommendationHint recommendNextLesson(StudentProfile profile, List<Lesson> lessons) {
    final hasMasteredVowels = profile.masteredLetters.length >= 2;
    final hasCompletedBasicWords = profile.completedLessons.length >= 2;
    final quizScore = profile.quizHistory.isEmpty ? 0.0 : profile.quizHistory.last;

    if (hasMasteredVowels && hasCompletedBasicWords && quizScore >= 0.7) {
      return const RecommendationHint(
        target: 'consonants',
        reason: 'Vowels are mastered and quiz performance is strong.',
      );
    }

    if (profile.speakingProgress.values.any((value) => value == 'attempted')) {
      return const RecommendationHint(
        target: 'pronunciation-practice',
        reason: 'Speaking practice should be reinforced this session.',
      );
    }

    return const RecommendationHint(
      target: 'vowels',
      reason: 'Start with a gentle review and build confidence.',
    );
  }
}

class RecommendationHint {
  const RecommendationHint({required this.target, required this.reason});

  final String target;
  final String reason;
}
