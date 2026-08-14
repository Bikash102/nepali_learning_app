class NepaliAlphabetItem {
  final String letter;
  final String pronunciation;
  final String example;

  const NepaliAlphabetItem({
    required this.letter,
    required this.pronunciation,
    required this.example,
  });
}

const List<NepaliAlphabetItem> nepaliAlphabet = [
  NepaliAlphabetItem(letter: 'अ', pronunciation: 'A', example: 'अमृत'),
  NepaliAlphabetItem(letter: 'आ', pronunciation: 'AA', example: 'आमा'),
  NepaliAlphabetItem(letter: 'इ', pronunciation: 'I', example: 'इन्द्र'),
  NepaliAlphabetItem(letter: 'ई', pronunciation: 'II', example: 'ईश्वर'),
  NepaliAlphabetItem(letter: 'उ', pronunciation: 'U', example: 'उपहार'),
  NepaliAlphabetItem(letter: 'ऊ', pronunciation: 'UU', example: 'ऊँचाई'),
  NepaliAlphabetItem(letter: 'ए', pronunciation: 'E', example: 'एक'),
  NepaliAlphabetItem(letter: 'ओ', pronunciation: 'O', example: 'ओखल'),
  NepaliAlphabetItem(letter: 'औ', pronunciation: 'AU', example: 'औषधि'),
];
