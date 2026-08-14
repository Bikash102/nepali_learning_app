import '../domain/report_model.dart';

class ReportService {
  const ReportService();

  ReportModel buildWeeklyReport({
    required int completedLessons,
    required int wordsLearned,
    required int speakingPractices,
    required String focusArea,
  }) {
    final summary =
        'This week: ✓ Learned $wordsLearned new words ✓ Completed $completedLessons lessons ✓ Practiced $focusArea';

    return ReportModel(
      id: 'weekly-report',
      userId: 'child',
      type: 'weekly',
      summary: summary,
      generatedAt: DateTime.now(),
      metrics: {
        'completedLessons': completedLessons,
        'wordsLearned': wordsLearned,
        'speakingPractices': speakingPractices,
        'focusArea': focusArea,
      },
    );
  }
}
