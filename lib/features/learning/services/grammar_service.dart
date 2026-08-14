import '../models/grammar_model.dart';

class GrammarService {
  List<GrammarModel> getGrammarForLevel(String level) {
    return _starterGrammar.where((item) => item.level == level).toList();
  }

  static const List<GrammarModel> _starterGrammar = [
    GrammarModel(
      id: 'noun',
      name: 'Noun',
      description: 'A noun names a person, place, or thing.',
      example: 'आमा, किताब, घर',
      category: 'noun',
      level: 'beginner',
    ),
    GrammarModel(
      id: 'pronoun',
      name: 'Pronoun',
      description: 'A pronoun replaces a noun in a sentence.',
      example: 'म, तिमी, उनी',
      category: 'pronoun',
      level: 'beginner',
    ),
    GrammarModel(
      id: 'verb',
      name: 'Verb',
      description: 'A verb shows action or state.',
      example: 'जान्छु, पढ्छु, बोल्छु',
      category: 'verb',
      level: 'beginner',
    ),
  ];
}
