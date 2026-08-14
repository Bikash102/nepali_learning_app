class Conversation {
  const Conversation({
    required this.id,
    required this.title,
    required this.level,
    required this.topic,
    required this.description,
    required this.scene,
    required this.character,
    required this.dialogues,
    required this.vocabulary,
    required this.audioReferences,
    required this.reward,
    required this.prerequisiteConversationId,
  });

  final String id;
  final String title;
  final String level;
  final String topic;
  final String description;
  final String scene;
  final String character;
  final List<Dialogue> dialogues;
  final List<String> vocabulary;
  final List<String> audioReferences;
  final String reward;
  final String? prerequisiteConversationId;
}

class Dialogue {
  const Dialogue({
    required this.speaker,
    required this.text,
    required this.meaning,
    required this.audioReference,
  });

  final String speaker;
  final String text;
  final String meaning;
  final String audioReference;
}
