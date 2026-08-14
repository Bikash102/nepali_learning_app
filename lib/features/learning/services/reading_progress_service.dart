class ReadingProgressService {
  int getReadingLevelScore(String level) {
    switch (level) {
      case 'level-1':
        return 1;
      case 'level-2':
        return 2;
      case 'level-3':
        return 3;
      case 'level-4':
        return 4;
      case 'level-5':
        return 5;
      default:
        return 1;
    }
  }

  Map<String, int> getSummary() {
    return {
      'readingLevel': 3,
      'grammarMastery': 2,
      'vocabularySize': 12,
      'listeningSkill': 3,
      'speakingConfidence': 2,
    };
  }
}
