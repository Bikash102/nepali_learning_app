import 'dart:async';

class AnalyticsConsent {
  const AnalyticsConsent({
    required this.allowAnalytics,
    required this.allowCrashReporting,
    this.allowCloudSync = false,
  });

  final bool allowAnalytics;
  final bool allowCrashReporting;
  final bool allowCloudSync;
}

class AnalyticsEvent {
  const AnalyticsEvent({
    required this.name,
    required this.timestamp,
    required this.properties,
  });

  final String name;
  final DateTime timestamp;
  final Map<String, Object?> properties;
}

abstract class AnalyticsEventSink {
  Future<void> recordEvent(AnalyticsEvent event);
}

class AnalyticsService {
  AnalyticsService({
    this.sink,
    AnalyticsConsent? consent,
    this.betaConfig,
  }) : _consent = consent ?? const AnalyticsConsent(allowAnalytics: true, allowCrashReporting: true);

  final AnalyticsEventSink? sink;
  final AnalyticsConsent _consent;
  final Object? betaConfig;

  Future<void> trackEvent(
    String name, {
    Map<String, Object?>? properties,
    bool isCrash = false,
    bool isPerformance = false,
  }) async {
    if (!_consent.allowAnalytics && !isCrash) {
      return;
    }

    if (isCrash && !_consent.allowCrashReporting) {
      return;
    }

    final sanitized = _sanitize(properties ?? const <String, Object?>{});
    final event = AnalyticsEvent(
      name: name,
      timestamp: DateTime.now(),
      properties: sanitized,
    );

    await sink?.recordEvent(event);
  }

  Future<void> trackError({
    required String name,
    required Object error,
    StackTrace? stackTrace,
    bool fatal = false,
  }) async {
    await trackEvent(
      name,
      properties: {
        'fatal': fatal,
        'errorType': error.runtimeType.toString(),
        'message': error.toString(),
      },
      isCrash: fatal,
    );
  }

  Map<String, Object?> _sanitize(Map<String, Object?> properties) {
    final sanitized = <String, Object?>{};
    for (final entry in properties.entries) {
      final key = entry.key;
      final value = entry.value;
      if (key.toLowerCase().contains('voice') || key.toLowerCase().contains('content') || key.toLowerCase().contains('personal')) {
        continue;
      }
      if (value is String && value.trim().isEmpty) {
        continue;
      }
      sanitized[key] = value;
    }
    return sanitized;
  }
}
