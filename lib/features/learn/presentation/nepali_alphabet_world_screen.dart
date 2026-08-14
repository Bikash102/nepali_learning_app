import 'package:flutter/material.dart';

import 'interactive_learning_path_screen.dart';

class NepaliAlphabetWorldScreen extends StatefulWidget {
  const NepaliAlphabetWorldScreen({super.key});

  @override
  State<NepaliAlphabetWorldScreen> createState() => _NepaliAlphabetWorldScreenState();
}

class _NepaliAlphabetWorldScreenState extends State<NepaliAlphabetWorldScreen> {
  bool _swarCompleted = false;
  bool _vyanjanCompleted = false;

  late final List<AlphabetCardData> _swarCards = _buildSwarCards();
  late final List<AlphabetCardData> _vyanjanCards = _buildVyanjanCards();

  Future<void> _openSwarFlashcards() async {
    final completed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AlphabetOverviewScreen(
          overviewTitle: 'स्वर Overview',
          deckTitle: 'स्वर Flashcards',
          deckSubtitle: 'अ → आ → इ → ई → उ → ऊ → ऋ → ए → ऐ → ओ → औ → अं → अः',
          cards: _swarCards,
        ),
      ),
    );

    if (completed == true && mounted) {
      setState(() {
        _swarCompleted = true;
      });

      final continueToVyanjan = await _showSwarCompletedDialog();
      if (continueToVyanjan == true && mounted) {
        await _openVyanjanFlashcards();
      }
    }
  }

  Future<bool?> _showSwarCompletedDialog() async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Swar Completed'),
          content: const Text('Great job! Ready for Vyanjan?'),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Start Vyanjan'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _openVyanjanFlashcards() async {
    if (!_swarCompleted) return;

    final completed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AlphabetOverviewScreen(
          overviewTitle: 'व्यञ्जन Overview',
          deckTitle: 'Vyanjan Flashcards',
          deckSubtitle: 'क → ख → ग → घ → ... → ज्ञ',
          cards: _vyanjanCards,
        ),
      ),
    );

    if (completed == true && mounted) {
      setState(() {
        _vyanjanCompleted = true;
      });
    }
  }

  Future<void> _openMatraOverview() async {
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => const MatraOverviewScreen(),
      ),
    );
  }

  Future<void> _openAdventurePath() async {
    if (!(_swarCompleted && _vyanjanCompleted)) return;

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => InteractiveLearningPathScreen(
          onOpenMatra: _openMatraOverview,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canOpenVyanjan = _swarCompleted;
    final canOpenAdventurePath = _swarCompleted && _vyanjanCompleted;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nepali Alphabet'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF3ECFF), Color(0xFFFFF9E8)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _HeroBanner(),
              const SizedBox(height: 16),
              _JourneyStepCard(
                stepNumber: 1,
                title: 'स्वर Flashcards',
                subtitle: 'अ → आ → इ → ई → उ → ऊ → ऋ → ए → ऐ → ओ → औ → अं → अः',
                color: const Color(0xFF5E60CE),
                icon: Icons.auto_awesome,
                isCompleted: _swarCompleted,
                isLocked: false,
                onTap: _openSwarFlashcards,
              ),
              const SizedBox(height: 12),
              _JourneyStepCard(
                stepNumber: 2,
                title: 'Vyanjan Flashcards',
                subtitle: 'क → ख → ग → घ → ... → ज्ञ',
                color: const Color(0xFF2D9C8B),
                icon: Icons.psychology_alt,
                isCompleted: _vyanjanCompleted,
                isLocked: !canOpenVyanjan,
                onTap: _openVyanjanFlashcards,
              ),
              const SizedBox(height: 12),
              _JourneyStepCard(
                stepNumber: 3,
                title: 'Adventure Path / Lessons',
                subtitle: 'Continue to your full lesson journey.',
                color: const Color(0xFFE07A2C),
                icon: Icons.map_outlined,
                isCompleted: false,
                isLocked: !canOpenAdventurePath,
                onTap: _openAdventurePath,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AlphabetOverviewScreen extends StatelessWidget {
  const AlphabetOverviewScreen({
    super.key,
    required this.overviewTitle,
    required this.deckTitle,
    required this.deckSubtitle,
    required this.cards,
  });

  final String overviewTitle;
  final String deckTitle;
  final String deckSubtitle;
  final List<AlphabetCardData> cards;

  Future<void> _startFlashcards(BuildContext context) async {
    final completed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AlphabetFlashcardBoardScreen(
          title: deckTitle,
          subtitle: deckSubtitle,
          cards: cards,
        ),
      ),
    );

    if (completed == true && context.mounted) {
      Navigator.of(context).pop(true);
    }
  }

  int _columnCount(double width) {
    if (cards.length == 36) {
      if (width < 360) return 3;
      if (width < 460) return 4;
      return 5;
    }

    if (width < 360) return 3;
    if (width < 560) return 4;
    return 5;
  }

  @override
  Widget build(BuildContext context) {
    final accentColor = cards.first.startColor;

    return Scaffold(
      appBar: AppBar(
        title: Text(overviewTitle),
        backgroundColor: accentColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'सबै अक्षरहरू एकसाथ हेरौँ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return GridView.builder(
                          itemCount: cards.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _columnCount(constraints.maxWidth),
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.05,
                          ),
                          itemBuilder: (context, index) {
                            final card = cards[index];
                            return _AlphabetOverviewTile(card: card);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => _startFlashcards(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text(
                      'Next',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AlphabetOverviewTile extends StatelessWidget {
  const _AlphabetOverviewTile({required this.card});

  final AlphabetCardData card;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [card.startColor, card.endColor],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: card.endColor.withValues(alpha: 0.20),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              card.character,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 48,
                fontWeight: FontWeight.w900,
                height: 1,
                shadows: [
                  Shadow(
                    color: Color(0x55000000),
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MatraOverviewScreen extends StatelessWidget {
  const MatraOverviewScreen({super.key});

  static const _consonants = <String>[
    'क', 'ख', 'ग', 'घ', 'ङ',
    'च', 'छ', 'ज', 'झ', 'ञ',
    'ट', 'ठ', 'ड', 'ढ', 'ण',
    'त', 'थ', 'द', 'ध', 'न',
    'प', 'फ', 'ब', 'भ', 'म',
    'य', 'र', 'ल', 'व', 'श',
    'ष', 'स', 'ह', 'क्ष', 'त्र',
    'ज्ञ',
  ];

  static const _matras = <String>[
    '', 'ा', 'ि', 'ी', 'ु', 'ू', 'े', 'ै', 'ो', 'ौ', 'ं', 'ः',
  ];

  List<String> get _combinations => [
    for (final consonant in _consonants)
      for (final matra in _matras) '$consonant$matra',
  ];

  int _columnCount(double width) {
    if (width >= 1080) return 12;
    if (width >= 720) return 8;
    if (width >= 480) return 6;
    if (width >= 340) return 4;
    return 3;
  }

  void _openCombination(BuildContext context, int initialIndex) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => MatraCombinationCardScreen(
          combinations: _combinations,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFFE07A2C);

    return Scaffold(
      appBar: AppBar(
        title: const Text('मात्रा / अक्षर जोड्ने Overview'),
        backgroundColor: accentColor,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1280),
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: _consonants.length,
              separatorBuilder: (context, index) => const SizedBox(height: 14),
              itemBuilder: (context, consonantIndex) {
                final rowStart = consonantIndex * _matras.length;
                return LayoutBuilder(
                  builder: (context, constraints) {
                    const spacing = 8.0;
                    final columns = _columnCount(constraints.maxWidth);
                    final tileWidth =
                        (constraints.maxWidth - (spacing * (columns - 1))) / columns;

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: List<Widget>.generate(_matras.length, (matraIndex) {
                        final combinationIndex = rowStart + matraIndex;
                        final combination = _combinations[combinationIndex];
                        final colors = _themeColorsAt(consonantIndex);

                        return SizedBox(
                          width: tileWidth,
                          height: 64,
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                            child: Ink(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [colors.$1, colors.$2]),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: colors.$2.withValues(alpha: 0.18),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(14),
                                onTap: () => _openCombination(context, combinationIndex),
                                child: Center(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8),
                                      child: Text(
                                        combination,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 30,
                                          fontWeight: FontWeight.w800,
                                          height: 1.2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class MatraCombinationCardScreen extends StatefulWidget {
  const MatraCombinationCardScreen({
    super.key,
    required this.combinations,
    required this.initialIndex,
  });

  final List<String> combinations;
  final int initialIndex;

  @override
  State<MatraCombinationCardScreen> createState() => _MatraCombinationCardScreenState();
}

class _MatraCombinationCardScreenState extends State<MatraCombinationCardScreen> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNext() {
    if (_currentIndex == widget.combinations.length - 1) {
      Navigator.of(context).pop();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  void _goToPrevious() {
    if (_currentIndex == 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = _themeColorsAt(_currentIndex ~/ 12);

    return Scaffold(
      appBar: AppBar(
        title: const Text('मात्रा / अक्षर जोड्ने'),
        backgroundColor: colors.$1,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Combination ${_currentIndex + 1} of ${widget.combinations.length}',
                style: TextStyle(
                  color: colors.$1,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.combinations.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final combination = widget.combinations[index];
                    final cardColors = _themeColorsAt(index ~/ 12);
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [cardColors.$1, cardColors.$2],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                        boxShadow: [
                          BoxShadow(
                            color: cardColors.$2.withValues(alpha: 0.24),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              combination,
                              key: ValueKey('matra-card-$combination'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 150,
                                fontWeight: FontWeight.w900,
                                height: 1.1,
                                shadows: [
                                  Shadow(
                                    color: Color(0x55000000),
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _currentIndex == 0 ? null : _goToPrevious,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Back'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _goToNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colors.$1,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AlphabetFlashcardBoardScreen extends StatefulWidget {
  const AlphabetFlashcardBoardScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.cards,
  });

  final String title;
  final String subtitle;
  final List<AlphabetCardData> cards;

  @override
  State<AlphabetFlashcardBoardScreen> createState() => _AlphabetFlashcardBoardScreenState();
}

class _AlphabetFlashcardBoardScreenState extends State<AlphabetFlashcardBoardScreen> {
  late final PageController _pageController;
  int _currentIndex = 0;

  bool get _isSwarDeck {
    if (widget.cards.isEmpty) return false;
    const swarSet = {'अ', 'आ', 'इ', 'ई', 'उ', 'ऊ', 'ऋ', 'ए', 'ऐ', 'ओ', 'औ', 'अं', 'अः'};
    return swarSet.contains(widget.cards.first.character);
  }

  String _buildSwarProgressBar(int learnedCount) {
    final filled = learnedCount.clamp(0, 10);
    final empty = (10 - filled).clamp(0, 10);
    return '${'█' * filled}${'░' * empty} $learnedCount/${widget.cards.length}';
  }

  String _buildLearnedLetters() {
    final learned = widget.cards
        .take(_currentIndex + 1)
        .map((card) => card.character)
        .join(' ');
    return learned;
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _logCardImagePath(_currentIndex);
    });
  }

  void _logCardImagePath(int index) {
    final card = widget.cards[index];
    debugPrint(
      '[AlphabetFlashcard] ${card.character} → ${card.exampleWord}: ${card.imagePath}',
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToNext() {
    if (_currentIndex < widget.cards.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    Navigator.of(context).pop(true);
  }

  void _goToPrevious() {
    if (_currentIndex == 0) {
      return;
    }
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeCard = widget.cards[_currentIndex];
    final progress = (_currentIndex + 1) / widget.cards.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: activeCard.startColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.subtitle,
                style: const TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  color: activeCard.startColor,
                  backgroundColor: activeCard.startColor.withValues(alpha: 0.18),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Card ${_currentIndex + 1} of ${widget.cards.length}',
                style: TextStyle(
                  color: activeCard.startColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (_isSwarDeck) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: activeCard.startColor.withValues(alpha: 0.25)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'स्वर Progress',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _buildSwarProgressBar(_currentIndex + 1),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: activeCard.startColor,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'You learned:',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _buildLearnedLetters(),
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 14),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.cards.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                    _logCardImagePath(index);
                  },
                  itemBuilder: (context, index) {
                    final card = widget.cards[index];
                    return AnimatedBuilder(
                      animation: _pageController,
                      builder: (context, child) {
                        double pageOffset = 1;
                        if (_pageController.hasClients && _pageController.position.haveDimensions) {
                          pageOffset = (_pageController.page ?? _currentIndex.toDouble()) - index;
                          pageOffset = (1 - (pageOffset.abs() * 0.18)).clamp(0.82, 1.0);
                        }
                        return Transform.scale(
                          scale: pageOffset,
                          child: child,
                        );
                      },
                      child: _FlashcardView(
                        key: ValueKey<String>(card.character),
                        card: card,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _currentIndex == 0 ? null : _goToPrevious,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Back'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _goToNext,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: activeCard.startColor,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FlashcardView extends StatefulWidget {
  const _FlashcardView({
    super.key,
    required this.card,
  });

  final AlphabetCardData card;

  @override
  State<_FlashcardView> createState() => _FlashcardViewState();
}

class _FlashcardViewState extends State<_FlashcardView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entryController;
  late final Animation<double> _letterScale;
  late final Animation<double> _letterFade;
  late final Animation<double> _imageFade;

  @override
  void initState() {
    super.initState();
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 720),
    );

    _letterScale = Tween<double>(begin: 0.70, end: 1.0).animate(
      CurvedAnimation(parent: _entryController, curve: Curves.easeOutBack),
    );
    _letterFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entryController, curve: const Interval(0.0, 0.68, curve: Curves.easeOut)),
    );
    _imageFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entryController, curve: const Interval(0.25, 1.0, curve: Curves.easeInOut)),
    );

    _entryController.forward();
  }

  @override
  void didUpdateWidget(covariant _FlashcardView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.card.character != widget.card.character) {
      _entryController
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _entryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _entryController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.card.startColor,
                widget.card.endColor,
              ],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
            boxShadow: [
              BoxShadow(
                color: widget.card.endColor.withValues(alpha: 0.24),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final shortest = constraints.biggest.shortestSide;
                final isTight = constraints.maxHeight < 320;
                final isNarrow = constraints.maxWidth < 430;
                final letterSize = (shortest * (isTight ? 0.28 : 0.38)).clamp(58.0, 144.0);
                final wordSize = (shortest * (isTight ? 0.10 : 0.12)).clamp(20.0, 36.0);
                final columnGap = isNarrow ? 10.0 : 18.0;

                return Column(
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            flex: isNarrow ? 4 : 5,
                            child: FadeTransition(
                              opacity: _letterFade,
                              child: ScaleTransition(
                                scale: _letterScale,
                                child: Padding(
                                  padding: EdgeInsets.only(left: isNarrow ? 8 : 18),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          widget.card.character,
                                          style: TextStyle(
                                            fontSize: letterSize,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white,
                                            height: 1.0,
                                            shadows: const [
                                              Shadow(
                                                color: Color(0x55000000),
                                                blurRadius: 8,
                                                offset: Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(height: isTight ? 8 : 16),
                                      Text(
                                        widget.card.exampleWord,
                                        textAlign: TextAlign.left,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: wordSize,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: columnGap),
                          Expanded(
                            flex: isNarrow ? 6 : 7,
                            child: _IllustrationStage(
                              imagePath: widget.card.imagePath,
                              imageOpacity: _imageFade.value,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: isTight ? 8 : 10),
                    FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Future audio ready.'),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.18),
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white.withValues(alpha: 0.40)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        padding: EdgeInsets.symmetric(
                          horizontal: isTight ? 12 : 16,
                          vertical: isTight ? 8 : 10,
                        ),
                        minimumSize: Size.fromHeight(isTight ? 34 : 40),
                      ),
                      icon: const Icon(Icons.volume_up_outlined),
                      label: const Text(
                        'Play',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(height: isTight ? 2 : 6),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFFFF1CC)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Nepali Alphabet',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          SizedBox(height: 8),
          Text(
            'Nepali Alphabet\n|\n├── Swar (13 images) ✅\n|\n└── Vyanjan (36 images) ✅',
            style: TextStyle(fontSize: 16, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}

class _JourneyStepCard extends StatelessWidget {
  const _JourneyStepCard({
    required this.stepNumber,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
    required this.isCompleted,
    required this.isLocked,
    required this.onTap,
  });

  final int stepNumber;
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;
  final bool isCompleted;
  final bool isLocked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = isLocked ? Colors.grey : color;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: isLocked ? null : onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: effectiveColor.withValues(alpha: 0.30)),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: effectiveColor.withValues(alpha: 0.15),
                child: Text(
                  '$stepNumber',
                  style: TextStyle(
                    color: effectiveColor,
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: Colors.black87)),
                    const SizedBox(height: 6),
                    Text(
                      isCompleted
                          ? 'Completed'
                          : isLocked
                          ? 'Complete previous step to unlock'
                          : 'Ready to start',
                      style: TextStyle(
                        color: isCompleted
                            ? Colors.green.shade700
                            : isLocked
                            ? Colors.black54
                            : effectiveColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isCompleted
                    ? Icons.check_circle
                    : isLocked
                    ? Icons.lock_outline
                    : icon,
                color: isCompleted ? Colors.green : effectiveColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _IllustrationStage extends StatelessWidget {
  const _IllustrationStage({required this.imagePath, required this.imageOpacity});

  final String? imagePath;
  final double imageOpacity;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white.withValues(alpha: 0.92),
            border: Border.all(color: Colors.white),
          ),
          child: AnimatedOpacity(
            opacity: imageOpacity,
            duration: const Duration(milliseconds: 220),
            child: imagePath == null
                ? const SizedBox.shrink()
                : Image.asset(
                    imagePath!,
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    fit: BoxFit.contain,
                    excludeFromSemantics: true,
                  ),
            ),
        );
      },
    );
  }
}

class AlphabetCardData {
  const AlphabetCardData({
    required this.character,
    required this.teachingLine,
    required this.exampleWord,
    required this.exampleWordLine,
    required this.educationalNote,
    required this.illustrationEmoji,
    required this.illustrationHint,
    this.imagePath,
    required this.audioPath,
    required this.startColor,
    required this.endColor,
  });

  final String character;
  final String teachingLine;
  final String exampleWord;
  final String exampleWordLine;
  final String educationalNote;
  final String illustrationEmoji;
  final String illustrationHint;
  final String? imagePath;
  final String audioPath;
  final Color startColor;
  final Color endColor;
}

List<AlphabetCardData> _buildSwarCards() {
  const Map<String, String> imagePathsByCharacter = {
    'अ': 'assets/images/original_alphabet/a_anar.PNG',
    'आ': 'assets/images/original_alphabet/aa_aama.PNG',
    'इ': 'assets/images/original_alphabet/i_inar.PNG',
    'ई': 'assets/images/original_alphabet/ee_ishwor.PNG',
    'उ': 'assets/images/original_alphabet/u-ullu.PNG',
    'ऊ': 'assets/images/original_alphabet/uu_0m.PNG',
    'ऋ': 'assets/images/original_alphabet/ri_ritu.PNG',
    'ए': 'assets/images/original_alphabet/e_ektara.PNG',
    'ऐ': 'assets/images/original_alphabet/ai_aina.PNG',
    'ओ': 'assets/images/original_alphabet/o_okhar.PNG',
    'औ': 'assets/images/original_alphabet/au_aushadhi.PNG',
    'अं': 'assets/images/original_alphabet/am_angur.PNG',
    'अः': 'assets/images/original_alphabet/aha_special.PNG',
  };

  const base = [
    ('अ', 'अनार', '🍎', 'Fruit basket of pomegranates', 'A colorful pomegranate illustration.'),
    ('आ', 'आमा', '👩🏽‍🦱', 'Nepali mother in traditional dress', 'A respectful mother illustration in Nepali clothing.'),
    ('इ', 'इनार', '🪣', 'Traditional water well', 'इनारको चित्र।'),
    ('ई', 'ईश्वर', '🕉️', 'Respectful Hindu deity scene', 'A respectful educational illustration inspired by Shiva-Parvati.'),
    ('उ', 'उल्लु', '🦉', 'Cute owl', 'A cute owl illustration.'),
    ('ऊ', 'ॐ', '🕉️', 'Spiritual symbol', 'ॐ को विशेष चिन्ह।'),
    ('ऋ', 'ऋतु', '🌤️', 'Seasons and weather scene', 'Four seasons: वसन्त, ग्रीष्म, वर्षा, शरद.'),
    ('ए', 'एकतारा', '🎻', 'One-string instrument', 'A large ektara illustration, not a star.'),
    ('ऐ', 'ऐना', '🪞', 'Large mirror', 'A clear, child-friendly mirror illustration.'),
    ('ओ', 'ओखर', '🌰', 'Real walnut', 'A realistic walnut illustration.'),
    ('औ', 'औषधि', '🧴', 'Medicine bottle and pill', 'A clear medicine illustration.'),
    ('अं', 'अंगुर', '🍇', 'Bunch of grapes', 'अंगुरको मिठो घोगा।'),
    ('अः', 'विशेष अक्षर', '✨', 'Special visarga letter', 'अः एक विशेष अक्षर हो।'),
  ];

  return List<AlphabetCardData>.generate(base.length, (index) {
    final item = base[index];
    final colors = _themeColorsAt(index);
    return AlphabetCardData(
      character: item.$1,
      teachingLine: '${item.$1} बाट ${item.$2}',
      exampleWord: item.$2,
      exampleWordLine: '${item.$1} बाट ${item.$2}',
      educationalNote: item.$5,
      illustrationEmoji: item.$3,
      illustrationHint: item.$4,
      imagePath: imagePathsByCharacter[item.$1],
      audioPath: 'audio/swar/${_slugify(item.$1)}.mp3',
      startColor: colors.$1,
      endColor: colors.$2,
    );
  });
}

List<AlphabetCardData> _buildVyanjanCards() {
  const Map<String, String> imagePathsByCharacter = {
    'क': 'assets/images/original_alphabet/ka_kamal.PNG',
    'ख': 'assets/images/original_alphabet/kha_kharayo.PNG',
    'ग': 'assets/images/original_alphabet/ga_gai.PNG',
    'घ': 'assets/images/original_alphabet/gha_ghar.PNG',
    'ङ': 'assets/images/original_alphabet/nga_ngakar.PNG',
    'च': 'assets/images/original_alphabet/cha_danphe.PNG',
    'छ': 'assets/images/original_alphabet/chha_chhata.PNG',
    'ज': 'assets/images/original_alphabet/ja_janaki_mandir.PNG',
    'झ': 'assets/images/original_alphabet/jha_jhanda.PNG',
    'ञ': 'assets/images/original_alphabet/nya_nyakar.PNG',
    'ट': 'assets/images/original_alphabet/ta_tapari.PNG',
    'ठ': 'assets/images/original_alphabet/tha_theki.PNG',
    'ड': 'assets/images/original_alphabet/da_damaru.PNG',
    'ढ': 'assets/images/original_alphabet/dha_dhaka_topi.PNG',
    'ण': 'assets/images/original_alphabet/na_nanakar.PNG',
    'त': 'assets/images/original_alphabet/ta_tara.PNG',
    'थ': 'assets/images/original_alphabet/tha_thali.PNG',
    'द': 'assets/images/original_alphabet/da_diyo.PNG',
    'ध': 'assets/images/original_alphabet/dha_dhup.PNG',
    'न': 'assets/images/original_alphabet/na_namaskar.PNG',
    'प': 'assets/images/original_alphabet/pa_pashupatinath.PNG',
    'फ': 'assets/images/original_alphabet/pha_phool.PNG',
    'ब': 'assets/images/original_alphabet/ba_buddha.PNG',
    'भ': 'assets/images/original_alphabet/bha_bhaando.PNG',
    'म': 'assets/images/original_alphabet/ma_madal.PNG',
    'य': 'assets/images/original_alphabet/ya_yoga.PNG',
    'र': 'assets/images/original_alphabet/ra_roti.PNG',
    'ल': 'assets/images/original_alphabet/la_laliguras.PNG',
    'व': 'assets/images/original_alphabet/wa-ban.PNG',
    'श': 'assets/images/original_alphabet/sha_shiva.PNG',
    'ष': 'assets/images/original_alphabet/sha_shatkon.PNG',
    'स': 'assets/images/original_alphabet/sa_sarangi.PNG',
    'ह': 'assets/images/original_alphabet/ha_himal.PNG',
    'क्ष': 'assets/images/original_alphabet/ksha_kshama.PNG',
    'त्र': 'assets/images/original_alphabet/tra_trishul.PNG',
    'ज्ञ': 'assets/images/original_alphabet/gya_gyan.PNG',
  };

  const base = [
    ('क', 'कमल', '🪷', 'Lotus flower', 'कमलको फूल'),
    ('ख', 'खरायो', '🐇', 'Cute rabbit', 'खरायो'),
    ('ग', 'गाई', '🐄', 'Nepali cow', 'गाई'),
    ('घ', 'घर', '🏠', 'Traditional Nepali house', 'नेपालको परम्परागत घर'),
    ('ङ', 'ङकार', '🔤', 'Rare letter introduction', 'विशेष अक्षर परिचय'),
    ('च', 'चरा (डाँफे)', '🐦', 'Nepali bird', 'नेपाली चरा'),
    ('छ', 'छाता', '☂️', 'Clear umbrella', 'नेपाली छाता'),
    ('ज', 'जानकी मन्दिर', '🟠', 'Sweet jalebi', 'जलेबी'),
    ('झ', 'झन्डा', '💧', 'Waterfall', 'नेपालको झरना'),
    ('ञ', 'ञकार', '🔤', 'Rare letter introduction', 'विशेष अक्षर परिचय'),
    ('ट', 'टपरी', '🧺', 'Leaf basket', 'सालको पातको टपरी'),
    ('ठ', 'ठेकी', '🪵', 'Wooden curd container', 'नेपाली काठको ठेकी'),
    ('ड', 'डमरु', '🥁', 'Religious damaru', 'धार्मिक/सांस्कृतिक डमरु'),
    ('ढ', 'ढाका टोपी', '🧶', 'Dhaka pattern', 'ढाका टोपी/ढाका कपडा'),
    ('ण', 'णकार', '🔤', 'Rare letter introduction', 'विशेष अक्षर परिचय'),
    ('त', 'तारा', '⭐', 'Star', 'तारा'),
    ('थ', 'थाली', '🍽️', 'Nepali plate', 'नेपाली थाली'),
    ('द', 'दियो', '🪔', 'Oil lamp', 'पूजा गर्ने दियो'),
    ('ध', 'धुप', '🪔', 'Incense', 'धार्मिक धुप'),
    ('न', 'नमस्ते', '🙏', 'Respectful greeting', 'नेपाली संस्कार'),
    ('प', 'पशुपतिनाथ', '🛕', 'Pashupatinath temple', 'पशुपतिनाथ मन्दिर'),
    ('फ', 'फूल', '🌸', 'Flower', 'फूल'),
    ('ब', 'बुद्ध', '🧘', 'Lord Buddha', 'भगवान बुद्धको शान्त चित्र'),
    ('भ', 'भाँडो', '🏺', 'Clay pot', 'नेपाली माटोको भाँडो'),
    ('म', 'मादल', '🥁', 'Folk instrument', 'नेपाली लोक बाजा'),
    ('य', 'योग', '🧘‍♂️', 'Yoga pose', 'योग गर्ने व्यक्ति'),
    ('र', 'रोटी', '🫓', 'Nepali roti', 'नेपाली रोटी'),
    ('ल', 'लालीगुराँस', '🌺', 'National flower', 'नेपालको राष्ट्रिय फूल'),
    ('व', 'वन', '🌲', 'Forest', 'नेपाली जंगल'),
    ('श', 'शिव', '🕉️', 'Lord Shiva', 'भगवान शिवको सांस्कृतिक चित्र'),
    ('ष', 'षट्कोण', '⬡', 'Hexagon', 'विशेष अक्षर परिचय'),
    ('स', 'सारङ्गी', '🎻', 'Sarangi instrument', 'नेपाली बाजा'),
    ('ह', 'हिमाल', '🏔️', 'Mountain', 'नेपालको हिमाल'),
    ('क्ष', 'क्षमा', '🤝', 'Forgiveness', 'राम्रो संस्कार/शिक्षा'),
    ('त्र', 'त्रिशूल', '🔱', 'Trident', 'धार्मिक सांस्कृतिक प्रतीक'),
    ('ज्ञ', 'ज्ञान', '📚', 'Knowledge book', 'पुस्तक/शिक्षा'),
  ];

  return List<AlphabetCardData>.generate(base.length, (index) {
    final item = base[index];
    final colors = _themeColorsAt(index + 11);
    return AlphabetCardData(
      character: item.$1,
      teachingLine: '${item.$1} बाट ${item.$2}',
      exampleWord: item.$2,
      exampleWordLine: '${item.$1} बाट ${item.$2}',
      educationalNote: item.$5,
      illustrationEmoji: item.$3,
      illustrationHint: item.$4,
      imagePath: imagePathsByCharacter[item.$1],
      audioPath: 'audio/byanjan/${_slugify(item.$1)}.mp3',
      startColor: colors.$1,
      endColor: colors.$2,
    );
  });
}

(Color, Color) _themeColorsAt(int index) {
  const palette = <(Color, Color)>[
    (Color(0xFFFF6B6B), Color(0xFFFF9F68)),
    (Color(0xFF4D96FF), Color(0xFF6BCBFF)),
    (Color(0xFFFF8E3C), Color(0xFFFFC75F)),
    (Color(0xFFFF5D8F), Color(0xFFFF99AC)),
    (Color(0xFF2EB872), Color(0xFF88D66C)),
    (Color(0xFF7D5FFF), Color(0xFFB084F5)),
  ];

  return palette[index % palette.length];
}

String _slugify(String value) {
  final mapped = {
    'अ': 'a',
    'आ': 'aa',
    'इ': 'i',
    'ई': 'ii',
    'उ': 'u',
    'ऊ': 'uu',
    'ऋ': 'ri',
    'ए': 'e',
    'ऐ': 'ai',
    'ओ': 'o',
    'औ': 'au',
    'क': 'ka',
    'ख': 'kha',
    'ग': 'ga',
    'घ': 'gha',
    'ङ': 'nga',
    'च': 'cha',
    'छ': 'chha',
    'ज': 'ja',
    'झ': 'jha',
    'ञ': 'nya',
    'ट': 'tta',
    'ठ': 'ttha',
    'ड': 'dda',
    'ढ': 'ddha',
    'ण': 'nna',
    'त': 'ta',
    'थ': 'tha',
    'द': 'da',
    'ध': 'dha',
    'न': 'na',
    'प': 'pa',
    'फ': 'pha',
    'ब': 'ba',
    'भ': 'bha',
    'म': 'ma',
    'य': 'ya',
    'र': 'ra',
    'ल': 'la',
    'व': 'wa',
    'श': 'sha',
    'ष': 'ssa',
    'स': 'sa',
    'ह': 'ha',
    'क्ष': 'ksha',
    'त्र': 'tra',
    'ज्ञ': 'gya',
  };

  return mapped[value] ?? value;
}
