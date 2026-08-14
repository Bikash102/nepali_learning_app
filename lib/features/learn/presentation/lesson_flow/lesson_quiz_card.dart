import 'package:flutter/material.dart';
import '../../../../core/analytics/analytics_service.dart';
import '../../../../core/beta/beta_config.dart';

class LessonQuizCard extends StatelessWidget {
  LessonQuizCard({
    super.key,
    required this.question,
    required this.options,
    required this.selectedAnswer,
    required this.onSelect,
    required this.onContinue,
  });

  final String question;
  final List<String> options;
  final String? selectedAnswer;
  final ValueChanged<String> onSelect;
  final VoidCallback onContinue;
  final AnalyticsService _analyticsService = AnalyticsService(
    consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
    betaConfig: const BetaConfig(verboseLogging: true),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(question, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: options
              .map(
                (option) => ChoiceChip(
                  label: Text(option),
                  selected: selectedAnswer == option,
                  onSelected: (_) async {
                    await _analyticsService.trackEvent('QuizStarted', properties: {'answer': option});
                    onSelect(option);
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        if (selectedAnswer != null)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text('You chose $selectedAnswer. Nice work!'),
          ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: selectedAnswer == null
                ? null
                : () async {
                    await _analyticsService.trackEvent('QuizCompleted', properties: {'answer': selectedAnswer});
                    onContinue();
                  },
            child: const Text('Continue'),
          ),
        ),
      ],
    );
  }
}
