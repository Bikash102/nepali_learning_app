import '../domain/content_ai_repository.dart';
import '../domain/content_ecosystem_models.dart';

class ContentAiRepository implements ContentAiRepositoryContract {
  @override
  List<ContentPack> getContentPacks() {
    return const [
      ContentPack(
        id: 'pack-language-basics',
        title: 'Language Basics',
        category: ContentCategory.languageLessons,
        version: '1.0.0',
        description: 'Installable Nepali alphabet, vocabulary, and pronunciation content.',
        isInstalled: true,
        lifecycleStatus: ContentLifecycleStatus.published,
        compatibilityVersion: '1.0.0',
      ),
      ContentPack(
        id: 'pack-festivals',
        title: 'Festivals and Culture',
        category: ContentCategory.festivals,
        version: '0.9.0',
        description: 'Seasonal cultural lessons with stories and activities.',
        isInstalled: false,
        lifecycleStatus: ContentLifecycleStatus.approved,
        compatibilityVersion: '1.0.0',
      ),
      ContentPack(
        id: 'pack-story-journeys',
        title: 'Story Journeys',
        category: ContentCategory.stories,
        version: '1.1.0',
        description: 'Narrative reading packs for reading fluency and comprehension.',
        isInstalled: true,
        lifecycleStatus: ContentLifecycleStatus.published,
        compatibilityVersion: '1.0.0',
      ),
    ];
  }

  @override
  List<AiServiceDefinition> getAiServices() {
    return const [
      AiServiceDefinition(
        id: 'ai-tutor',
        name: 'AI Tutor',
        description: 'Provides guidance, pacing, and personalized learning suggestions.',
        providerInterface: 'IAiTutorProvider',
        isEnabled: true,
      ),
      AiServiceDefinition(
        id: 'pronunciation-coach',
        name: 'Pronunciation Coach',
        description: 'Analyzes speech quality and recommends targeted practice.',
        providerInterface: 'IPronunciationCoachProvider',
        isEnabled: true,
      ),
      AiServiceDefinition(
        id: 'conversation-partner',
        name: 'Conversation Partner',
        description: 'Supports role-play and dialogue practice.',
        providerInterface: 'IConversationPartnerProvider',
        isEnabled: true,
      ),
      AiServiceDefinition(
        id: 'reading-coach',
        name: 'Reading Coach',
        description: 'Helps with fluency, decoding, and comprehension.',
        providerInterface: 'IReadingCoachProvider',
        isEnabled: false,
      ),
      AiServiceDefinition(
        id: 'writing-assistant',
        name: 'Writing Assistant',
        description: 'Supports sentence creation and feedback.',
        providerInterface: 'IWritingAssistantProvider',
        isEnabled: false,
      ),
    ];
  }

  @override
  List<ExtensionPoint> getExtensionPoints() {
    return const [
      ExtensionPoint(
        id: 'subjects',
        name: 'New subjects',
        description: 'Enables future science, math, music, and coding packs.',
        supportsRuntimeInstall: true,
      ),
      ExtensionPoint(
        id: 'languages',
        name: 'New languages',
        description: 'Supports multilingual content packs and localized experiences.',
        supportsRuntimeInstall: true,
      ),
      ExtensionPoint(
        id: 'seasonal',
        name: 'Seasonal content',
        description: 'Allows holiday and event-based packs to be installed or scheduled.',
        supportsRuntimeInstall: true,
      ),
      ExtensionPoint(
        id: 'premium',
        name: 'Premium lesson packs',
        description: 'Supports paid or gated premium ecosystems.',
        supportsRuntimeInstall: false,
      ),
    ];
  }
}
