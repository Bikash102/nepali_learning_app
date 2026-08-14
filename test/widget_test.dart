import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/core/analytics/analytics_service.dart';
import 'package:nepali_learning_app/core/analytics/performance_monitor.dart';
import 'package:nepali_learning_app/main.dart';

void main() {
  testWidgets('shows the profile and home screen content', (tester) async {
    await tester.pumpWidget(
      MyApp(
        analyticsService: AnalyticsService(
          consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
        ),
        performanceMonitor: const PerformanceMonitor(),
      ),
    );

    expect(find.text('Choose your profile'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
