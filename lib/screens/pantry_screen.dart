import 'package:material_ui/material_ui.dart';
import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';
import 'recipe_detail_screen.dart';

class PantryScreen extends StatefulWidget {
  const PantryScreen({super.key});

  @override
  State<PantryScreen> createState() => _PantryScreenState();
}

class _PantryScreenState extends State<PantryScreen> {
  final Set<String> _selectedIngredientIds = {'telur', 'bawang_merah', 'bawang_putih', 'cabai'};

  void _selectKosStarterPack() {
    setState(() {
      _selectedIngredientIds.clear();
      _selectedIngredientIds.addAll([
        'telur',
        'nasi',
        'mie',
        'bawang_merah',
        'bawang_putih',
        'cabai',
        'kecap_manis',
      ]);
    });
  }

  void _clearAllIngredients() {
    setState(() {
      _selectedIngredientIds.clear();
    });
  }

  List<_MatchedRecipe> _getMatchedRecipes() {
    if (_selectedIngredientIds.isEmpty) return [];

    final List<_MatchedRecipe> results = [];

    for (final recipe in RecipeData.recipes) {
      if (recipe.rawIngredients.isEmpty) continue;

      final matched = recipe.rawIngredients
          .where((ing) => _selectedIngredientIds.contains(ing))
          .toList();
      final missing = recipe.rawIngredients
          .where((ing) => !_selectedIngredientIds.contains(ing))
          .toList();

      final matchPercent = (matched.length / recipe.rawIngredients.length) * 100;

      // Only include recipes where at least 1 ingredient matches
      if (matched.isNotEmpty) {
        results.add(_MatchedRecipe(
          recipe: recipe,
          matchPercent: matchPercent.round(),
          matchedIngredients: matched,
          missingIngredients: missing,
        ));
      }
    }

    // Sort: highest match percentage first, then least missing ingredients
    results.sort((a, b) {
      final matchCompare = b.matchPercent.compareTo(a.matchPercent);
      if (matchCompare != 0) return matchCompare;
      return a.missingIngredients.length.compareTo(b.missingIngredients.length);
    });

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final matchedRecipes = _getMatchedRecipes();
    final fullMatches = matchedRecipes.where((m) => m.missingIngredients.isEmpty).toList();
    final partialMatches = matchedRecipes.where((m) => m.missingIngredients.isNotEmpty).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Dapur & Kulkas Kos'),
        actions: [
          if (_selectedIngredientIds.isNotEmpty)
            TextButton(
              onPressed: _clearAllIngredients,
              child: const Text(
                'Kosongkan',
                style: TextStyle(color: AppTheme.danger, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Header Explanation
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.primaryLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.primary.withAlpha(50)),
                ),
                child: Row(
                  children: [
                    const Text('🧊', style: TextStyle(fontSize: 32)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Punya bahan apa saja di kos?',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryDark,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Pilih bahan yang tersedia di bawah, kami rekomendasikan resep yang pas tanpa buang uang!',
                            style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Starter Pack Button
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton.icon(
                onPressed: _selectKosStarterPack,
                icon: const Icon(Icons.flash_on, size: 16, color: AppTheme.accent),
                label: const Text('Pilih Bahan Standar Kosan (Starter Pack)'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.textDark,
                  side: const BorderSide(color: Color(0xFFCBD5E1)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          // Ingredient Selector Chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Pilih Bahan Kamu:',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                      ),
                      Text(
                        '${_selectedIngredientIds.length} Bahan Terpilih',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 8,
                    children: RecipeData.commonIngredients.map((item) {
                      final isSelected = _selectedIngredientIds.contains(item.id);
                      return FilterChip(
                        avatar: Text(item.emoji, style: const TextStyle(fontSize: 14)),
                        label: Text(
                          item.name,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                            color: isSelected ? Colors.white : AppTheme.textDark,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: AppTheme.primary,
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          color: isSelected ? AppTheme.primary : const Color(0xFFE2E8F0),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedIngredientIds.add(item.id);
                            } else {
                              _selectedIngredientIds.remove(item.id);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // Results Section
          if (_selectedIngredientIds.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: const [
                    Text('🥘', style: TextStyle(fontSize: 48)),
                    SizedBox(height: 12),
                    Text(
                      'Pilih Minimal 1 Bahan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Centang bahan yang ada di kosmu untuk melihat menu apa yang bisa dimasak sekarang!',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: AppTheme.textMuted),
                    ),
                  ],
                ),
              ),
            )
          else ...[
            // 100% Matches (Bisa Langsung Masak!)
            if (fullMatches.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppTheme.budgetGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check, size: 14, color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Bisa Langsung Masak! (${fullMatches.length} Menu)',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.budgetGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return _buildPantryRecipeCard(fullMatches[index]);
                    },
                    childCount: fullMatches.length,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
            ],

            // Partial Matches
            if (partialMatches.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Row(
                    children: [
                      const Text('🛒', style: TextStyle(fontSize: 16)),
                      const SizedBox(width: 8),
                      Text(
                        'Bisa Dimasak Jika Belanja Sedikit (${partialMatches.length} Menu)',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return _buildPantryRecipeCard(partialMatches[index]);
                    },
                    childCount: partialMatches.length,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildPantryRecipeCard(_MatchedRecipe match) {
    final r = match.recipe;
    final isFullMatch = match.missingIngredients.isEmpty;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => RecipeDetailScreen(recipe: r),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: isFullMatch
                          ? AppTheme.budgetGreenLight
                          : AppTheme.primaryLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(r.emoji, style: const TextStyle(fontSize: 26)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              r.formattedCost,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.budgetGreen,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '•  ${r.minutes} mnt',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppTheme.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isFullMatch
                          ? AppTheme.budgetGreen
                          : const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${match.matchPercent}% Cocok',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Ingredient checklist breakdown
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle, size: 14, color: AppTheme.budgetGreen),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Sudah ada: ${_formatIngredientsList(match.matchedIngredients)}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF15803D),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (match.missingIngredients.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.shopping_bag_outlined, size: 14, color: Color(0xFFD97706)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Perlu beli: ${_formatIngredientsList(match.missingIngredients)}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFFB45309),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatIngredientsList(List<String> ids) {
    return ids.map((id) {
      final found = RecipeData.commonIngredients.where((i) => i.id == id);
      return found.isNotEmpty ? found.first.name : id;
    }).join(', ');
  }
}

class _MatchedRecipe {
  final Recipe recipe;
  final int matchPercent;
  final List<String> matchedIngredients;
  final List<String> missingIngredients;

  _MatchedRecipe({
    required this.recipe,
    required this.matchPercent,
    required this.matchedIngredients,
    required this.missingIngredients,
  });
}
