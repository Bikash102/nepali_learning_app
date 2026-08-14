class SentenceRepository {
  List<String> getExampleSentences(String wordId) {
    switch (wordId) {
      case 'kamal':
        return ['यो कमल हो।', 'कमल रातो छ।'];
      case 'kag':
        return ['काग उड्छ।', 'काग रातमा बोल्छ।'];
      case 'kitaab':
        return ['म किताब पढ्छु।', 'किताब राम्रो छ।'];
      default:
        return ['यो शब्द राम्रो छ।'];
    }
  }
}
