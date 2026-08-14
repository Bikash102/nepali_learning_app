enum ContentLifecycleStatus {
  draft,
  review,
  approved,
  published,
  deprecated,
  archived,
}

enum ContentCategory {
  languageLessons,
  stories,
  games,
  vocabulary,
  readingBooks,
  culture,
  festivals,
  science,
  mathematics,
  music,
  coding,
}

class ContentPack {
  const ContentPack({
    required this.id,
    required this.title,
    required this.category,
    required this.version,
    required this.description,
    required this.isInstalled,
    required this.lifecycleStatus,
    required this.compatibilityVersion,
  });

  final String id;
  final String title;
  final ContentCategory category;
  final String version;
  final String description;
  final bool isInstalled;
  final ContentLifecycleStatus lifecycleStatus;
  final String compatibilityVersion;
}

class AiServiceDefinition {
  const AiServiceDefinition({
    required this.id,
    required this.name,
    required this.description,
    required this.providerInterface,
    required this.isEnabled,
  });

  final String id;
  final String name;
  final String description;
  final String providerInterface;
  final bool isEnabled;
}

class ExtensionPoint {
  const ExtensionPoint({
    required this.id,
    required this.name,
    required this.description,
    required this.supportsRuntimeInstall,
  });

  final String id;
  final String name;
  final String description;
  final bool supportsRuntimeInstall;
}
