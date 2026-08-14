class AnalyticsEvent {
  const AnalyticsEvent({
    required this.name,
    required this.metadata,
    required this.timestamp,
  });

  final String name;
  final Map<String, dynamic> metadata;
  final DateTime timestamp;
}

class AnalyticsEventService {
  AnalyticsEvent buildEvent(String name, Map<String, dynamic> metadata) {
    return AnalyticsEvent(
      name: name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_').replaceAll(RegExp(r'^_|_$'), ''),
      metadata: Map<String, dynamic>.from(metadata),
      timestamp: DateTime.now(),
    );
  }
}
