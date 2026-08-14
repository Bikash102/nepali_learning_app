class ConversationResponse {
  const ConversationResponse({
    required this.score,
    required this.feedback,
    required this.tips,
    required this.isOffline,
  });

  final double score;
  final String feedback;
  final List<String> tips;
  final bool isOffline;
}
