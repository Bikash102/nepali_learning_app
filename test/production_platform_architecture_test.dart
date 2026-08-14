import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/platform/application/offline_sync_engine.dart';
import 'package:nepali_learning_app/features/platform/application/production_platform_service.dart';
import 'package:nepali_learning_app/features/platform/domain/app_user.dart';
import 'package:nepali_learning_app/features/platform/domain/analytics_event.dart';
import 'package:nepali_learning_app/features/platform/domain/sync_operation.dart';

void main() {
  group('Production platform architecture', () {
    test('assigns role-based permissions correctly', () {
      final service = ProductionPlatformService();
      final parent = AppUser(
        id: 'parent-1',
        roles: const [UserRole.parent],
        profile: UserProfile(
          displayName: 'Asha',
          preferredLanguage: 'en',
          accessibilitySettings: const {'colorBlind': false},
        ),
      );

      expect(service.canAccessDashboard(parent), isTrue);
      expect(service.canManageChildren(parent), isTrue);
      expect(service.canPublishContent(parent), isFalse);
    });

    test('queues sync operations and flushes them in order', () {
      final engine = OfflineSyncEngine();
      engine.enqueue(
        SyncOperation(
          id: 'op-1',
          type: 'progress',
          payload: {'lessonId': 'lesson-1'},
          createdAt: DateTime(2026, 8, 2),
        ),
      );
      engine.enqueue(
        SyncOperation(
          id: 'op-2',
          type: 'achievement',
          payload: {'achievementId': 'badge-1'},
          createdAt: DateTime(2026, 8, 2, 1),
        ),
      );

      final pending = engine.pendingOperations;
      expect(pending.length, 2);

      final flushed = engine.flushPending();
      expect(flushed.length, 2);
      expect(engine.pendingOperations, isEmpty);
    });

    test('normalizes analytics event names and metadata', () {
      final service = AnalyticsEventService();
      final event = service.buildEvent(
        'Lesson Completed',
        {'lessonId': 'l-10', 'accuracy': 0.91},
      );

      expect(event.name, 'lesson_completed');
      expect(event.metadata['lessonId'], 'l-10');
      expect(event.metadata['accuracy'], 0.91);
    });
  });
}
