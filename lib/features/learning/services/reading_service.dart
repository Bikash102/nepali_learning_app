import '../models/sentence_model.dart';
import '../models/story_model.dart';

class ReadingService {
  List<SentenceModel> getSentencesForLevel(String level) {
    return _starterSentences.where((sentence) => sentence.level == level).toList();
  }

  List<StoryModel> getStories() {
    return _starterStories;
  }

  static const List<SentenceModel> _starterSentences = [
    SentenceModel(
      id: 'sentence-1',
      text: 'यो किताब हो।',
      romanization: 'yo kitaab ho.',
      translation: 'This is a book.',
      audioPath: 'audio/sentence1.mp3',
      imagePath: 'images/book.png',
      level: 'level-1',
      tags: ['noun', 'copula'],
      wordOrder: ['यो', 'किताब', 'हो'],
    ),
    SentenceModel(
      id: 'sentence-2',
      text: 'म विद्यालय जान्छु।',
      romanization: 'ma bidyalaya jaanchhu.',
      translation: 'I go to school.',
      audioPath: 'audio/sentence2.mp3',
      imagePath: 'images/school.png',
      level: 'level-2',
      tags: ['pronoun', 'verb'],
      wordOrder: ['म', 'विद्यालय', 'जान्छु'],
    ),
    SentenceModel(
      id: 'sentence-3',
      text: 'आमा खाना पकाउनुहुन्छ।',
      romanization: 'aamaa khaanaa pakaunu huncha.',
      translation: 'Mother cooks food.',
      audioPath: 'audio/sentence3.mp3',
      imagePath: 'images/food.png',
      level: 'level-3',
      tags: ['noun', 'verb', 'honorific'],
      wordOrder: ['आमा', 'खाना', 'पकाउनुहुन्छ'],
    ),
  ];

  static const List<StoryModel> _starterStories = [
    StoryModel(
      id: 'story-1',
      title: 'कमल र काग',
      summary: 'A small story about a lotus and a crow.',
      content: 'कमल फूलमा बस्छ। काग अघि आउँछ।',
      audioPath: 'audio/story1.mp3',
      imagePath: 'images/story1.png',
      level: 'level-4',
      vocabulary: ['कमल', 'काग', 'फूल'],
      questions: ['कसको कथा हो?', 'कसले अघि आउँछ?'],
    ),
  ];
}
