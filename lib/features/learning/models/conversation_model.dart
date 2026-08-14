class ConversationModel {
  const ConversationModel({
    required this.id,
    required this.title,
    required this.dialogue,
    required this.audioPath,
    required this.level,
  });

  final String id;
  final String title;
  final List<String> dialogue;
  final String audioPath;
  final String level;
}
