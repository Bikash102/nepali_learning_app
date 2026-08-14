class ConversationQuestion {
  const ConversationQuestion({
    required this.id,
    required this.prompt,
    required this.expectedAnswer,
    required this.hint,
  });

  final String id;
  final String prompt;
  final String expectedAnswer;
  final String hint;
}
