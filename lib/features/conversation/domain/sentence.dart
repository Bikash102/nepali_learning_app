class Sentence {
  const Sentence({
    required this.id,
    required this.text,
    required this.meaning,
    required this.audioReference,
    required this.hint,
  });

  final String id;
  final String text;
  final String meaning;
  final String audioReference;
  final String hint;
}
