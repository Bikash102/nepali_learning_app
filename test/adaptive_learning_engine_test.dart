import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/adaptive_profile_service.dart';
import 'package:nepali_learning_app/features/learn/application/progress_use_case.dart';
import 'package:nepali_learning_app/features/learn/data/progress_repository.dart';
import 'package:nepali_learning_app/features/learn/domain/lesson.dart';
import 'package:nepali_learning_app/features/learn/domain/learning_progress.dart';
import 'package:nepali_learning_app/features/learn/domain/student_profile.dart';

void main() {
  group('AdaptiveLearningEngine', () {
    test('builds a review queue from difficulty signals', () async {
      final repository = InMemoryProgressRepository();
      await repository.saveProgress(const LearningProgress(lessonId: 'vowel-a', completed: true, streak: 1));
      final service = AdaptiveProfileService(progressUseCase: ProgressUseCase(repository: repository));
      final profile = await service.buildProfile(lessons: const [Lesson(
        id: 'vowel-a',
        title: 'अ',
        description: 'Intro',
        level: 'Beginner',
        estimatedMinutes: 5,
        icon: 'अ',
        category: 'vowels',
      )]);

      expect(profile.completedLessons, contains('vowel-a'));
      expect(service.buildReviewQueue(profile), isNotEmpty);
    });

    test('recommends consonants when vowels are mastered and quiz performance is strong', () {
      final service = AdaptiveProfileService();
      final profile = const StudentProfile(
        userId: 'child',
        currentLevel: 'Level 1',
        completedLessons: ['vowel-a', 'vowel-aa'],
        masteredLetters: ['अ', 'आ'],
        difficultLetters: ['क'],
        vocabularyStrength: {'vowel-a': 0.9},
        speakingProgress: {'vowel-a': 'mastered'},
        quizHistory: [0.8],
        practiceFrequency: {'vowel-a': 3},
      );

      final hint = service.recommendNextLesson(profile, const [Lesson(
        id: 'consonant-ka',
        title: 'क',
        description: 'Intro',
        level: 'Beginner',
        estimatedMinutes: 5,
        icon: 'क',
        category: 'consonants',
      )]);

      expect(hint.target, 'consonants');
    });
  });
}
