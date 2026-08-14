import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/adaptive_learning_service.dart';
import 'package:nepali_learning_app/features/learn/application/next_recommended_lesson_service.dart';
import 'package:nepali_learning_app/features/learn/domain/lesson.dart';
import 'package:nepali_learning_app/features/learn/domain/recommendation_profile.dart';
import 'package:nepali_learning_app/features/learn/application/lesson_session_service.dart';

void main() {
  group('AdaptiveLearningService', () {
    final lessons = <Lesson>[
      const Lesson(id: 'l1', title: 'Intro', description: '', level: '1', estimatedMinutes: 5, icon: '🎉', category: 'letters'),
      const Lesson(id: 'l2', title: 'Next', description: '', level: '1', estimatedMinutes: 6, icon: '📘', category: 'letters', prerequisiteLessonId: 'l1'),
      const Lesson(id: 'l3', title: 'Review', description: '', level: '1', estimatedMinutes: 7, icon: '✨', category: 'letters'),
    ];

    test('resumes an unfinished lesson before any other recommendation', () {
      final service = AdaptiveLearningService();
      final recommendation = service.recommendNextLesson(
        lessons: lessons,
        profile: RecommendationProfile(
          completedLessonIds: const {'l1'},
          quizAccuracyByLesson: const {'l1': 0.9},
          practiceFrequencyByLesson: const {'l1': 3},
          pronunciationPracticeCountByLesson: const {'l1': 2},
          timeSpentByLesson: const {'l1': 10},
          currentStreak: 2,
          reviewHistory: const ['l1'],
          lastCompletedLessonId: 'l1',
          lastActivityAt: DateTime.now(),
        ),
        sessions: {
          'l2': LessonSession(
            lessonId: 'l2',
            currentStep: 1,
            completed: false,
            lastUpdatedAt: DateTime.now(),
          ),
        },
      );

      expect(recommendation.kind, RecommendationKind.resumeLesson);
      expect(recommendation.lesson?.id, 'l2');
    });

    test('flags a weak lesson for review when quiz accuracy is low', () {
      final service = AdaptiveLearningService();
      final recommendation = service.recommendNextLesson(
        lessons: lessons,
        profile: RecommendationProfile(
          completedLessonIds: const {'l1', 'l3'},
          quizAccuracyByLesson: const {'l1': 0.6, 'l3': 0.95},
          practiceFrequencyByLesson: const {'l1': 1, 'l3': 4},
          pronunciationPracticeCountByLesson: const {'l1': 1, 'l3': 3},
          timeSpentByLesson: const {'l1': 4, 'l3': 12},
          currentStreak: 3,
          reviewHistory: const ['l3'],
          lastCompletedLessonId: 'l3',
          lastActivityAt: DateTime.now(),
        ),
        sessions: const {},
      );

      expect(recommendation.kind, RecommendationKind.reviewLesson);
      expect(recommendation.lesson?.id, 'l1');
    });

    test('recommends the next unlocked lesson when no review is needed', () {
      final service = AdaptiveLearningService();
      final recommendation = service.recommendNextLesson(
        lessons: lessons,
        profile: RecommendationProfile(
          completedLessonIds: const {'l1'},
          quizAccuracyByLesson: const {'l1': 0.9},
          practiceFrequencyByLesson: const {'l1': 3},
          pronunciationPracticeCountByLesson: const {'l1': 2},
          timeSpentByLesson: const {'l1': 8},
          currentStreak: 2,
          reviewHistory: const ['l1'],
          lastCompletedLessonId: 'l1',
          lastActivityAt: DateTime.now(),
        ),
        sessions: const {},
      );

      expect(recommendation.kind, RecommendationKind.nextLesson);
      expect(recommendation.lesson?.id, 'l2');
    });
  });
}
