import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/content_ai/data/content_ai_repository.dart';
import 'package:nepali_learning_app/features/content_ai/domain/content_ecosystem_models.dart';

void main() {
  group('Content and AI ecosystem scaffolding', () {
    test('repository returns installable content packs with versions', () {
      final repository = ContentAiRepository();
      final packs = repository.getContentPacks();

      expect(packs, isNotEmpty);
      expect(packs.first.version, isNotEmpty);
      expect(packs.first.isInstalled, isTrue);
      expect(packs.first.lifecycleStatus, equals(ContentLifecycleStatus.published));
    });

    test('repository exposes AI service interfaces for tutoring and pronunciation', () {
      final repository = ContentAiRepository();
      final services = repository.getAiServices();

      expect(services, isNotEmpty);
      expect(services.any((service) => service.name == 'AI Tutor'), isTrue);
      expect(services.any((service) => service.name == 'Pronunciation Coach'), isTrue);
    });

    test('repository exposes extension points for future modules', () {
      final repository = ContentAiRepository();
      final extensionPoints = repository.getExtensionPoints();

      expect(extensionPoints, isNotEmpty);
      expect(extensionPoints.any((point) => point.name == 'New subjects'), isTrue);
    });
  });
}
