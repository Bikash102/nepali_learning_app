import 'content_ecosystem_models.dart';

abstract class ContentAiRepositoryContract {
  List<ContentPack> getContentPacks();
  List<AiServiceDefinition> getAiServices();
  List<ExtensionPoint> getExtensionPoints();
}
