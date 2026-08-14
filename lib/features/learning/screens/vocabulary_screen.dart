import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../models/vocabulary_word.dart';
import '../services/category_repository.dart';
import '../services/word_repository.dart';
import '../widgets/word_card.dart';
import 'word_detail_screen.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  final WordRepository _wordRepository = WordRepository();
  final CategoryRepository _categoryRepository = CategoryRepository();
  late final List<String> _categories;
  String _selectedCategory = 'all';
  String _searchText = '';
  List<VocabularyWord> _words = [];

  @override
  void initState() {
    super.initState();
    _categories = ['all', ..._categoryRepository.getCategories()];
    _loadWords();
  }

  void _loadWords() {
    setState(() {
      _words = _selectedCategory == 'all'
          ? _wordRepository.search(query: _searchText)
          : _wordRepository.search(query: _searchText, category: _selectedCategory);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vocabulary'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: TextField(
                decoration: const InputDecoration(labelText: 'Search by letter, word, or meaning'),
                onChanged: (value) {
                  _searchText = value;
                  _loadWords();
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: _categories.map((category) {
                  final selected = _selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category == 'all' ? 'All' : category),
                    selected: selected,
                    onSelected: (_) {
                      setState(() {
                        _selectedCategory = category;
                      });
                      _loadWords();
                    },
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                itemCount: _words.length,
                separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final word = _words[index];
                  return WordCard(
                    word: word,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => WordDetailScreen(word: word)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
