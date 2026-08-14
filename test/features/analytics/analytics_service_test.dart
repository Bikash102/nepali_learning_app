import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/core/analytics/analytics_service.dart';
import 'package:nepali_learning_app/core/beta/beta_config.dart';

void main() {
  group('AnalyticsService', () {
    test('stores sanitized events when consent is enabled', () {
      final sink = _CollectingSink();
      final service = AnalyticsService(
        sink: sink,
        consent: const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true),
        betaConfig: const BetaConfig(verboseLogging: true),
      );

      service.trackEvent(
        'LessonStarted',
        properties: {
          'lessonId': 'lesson-1',
          'lessonName': 'Hello',
          'childVoice': 'secret-audio',
        },
      );

      expect(sink.events, hasLength(1));
      expect(sink.events.single.name, 'LessonStarted');
      expect(sink.events.single.properties['lessonId'], 'lesson-1');
      expect(sink.events.single.properties['lessonName'], 'Hello');
      expect(sink.events.single.properties.containsKey('childVoice'), isFalse);
    });

    test('suppresses tracking when consent is denied', () {
      final sink = _CollectingSink();
      final service = AnalyticsService(
        sink: sink,
        consent: const AnalyticsConsent(allowAnalytics: false, allowCrashReporting: false),
      );

      service.trackEvent('AppOpened');

      expect(sink.events, isEmpty);
    });
  });
}

class _CollectingSink implements AnalyticsEventSink {
  final List<AnalyticsEvent> events = <AnalyticsEvent>[];

  @override
  Future<void> recordEvent(AnalyticsEvent event) async {
    events.add(event);
  }
}
