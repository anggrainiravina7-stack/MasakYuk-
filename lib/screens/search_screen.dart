import 'package:material_ui/material_ui.dart';
import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';
import '../widgets/recipe_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'Semua';
  String _selectedDifficulty = 'Semua';
  int _maxMinutes = 0; // 0 means any
  int _maxCost = 0; // 0 means any

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Recipe> _getSearchResults() {
    return RecipeData.recipes.where((recipe) {
      // Query filter
      final q = _searchQuery.toLowerCase().trim();
      if (q.isNotEmpty) {
        final matchName = recipe.name.toLowerCase().contains(q);
        final matchDesc = recipe.description.toLowerCase().contains(q);
        final matchCat = recipe.category.toLowerCase().contains(q);
        final matchIng = recipe.ingredients.any((i) => i.toLowerCase().contains(q));
        final matchTags = recipe.tags.any((t) => t.toLowerCase().contains(q));

        if (!matchName && !matchDesc && !matchCat && !matchIng && !matchTags) {
          return false;
        }
      }

      // Category filter
      if (_selectedCategory != 'Semua' &&
          recipe.category.toLowerCase() != _selectedCategory.toLowerCase()) {
        return false;
      }

      // Difficulty filter
      if (_selectedDifficulty != 'Semua' &&
          recipe.difficulty.toLowerCase() != _selectedDifficulty.toLowerCase()) {
        return false;
      }

      // Minutes filter
      if (_maxMinutes > 0 && recipe.minutes > _maxMinutes) {
        return false;
      }

      // Cost filter
      if (_maxCost > 0 && recipe.estimatedCost > _maxCost) {
        return false;
      }

      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedCategory = 'Semua';
      _selectedDifficulty = 'Semua';
      _maxMinutes = 0;
      _maxCost = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final results = _getSearchResults();
    final hasActiveFilter = _searchQuery.isNotEmpty ||
        _selectedCategory != 'Semua' ||
        _selectedDifficulty != 'Semua' ||
        _maxMinutes > 0 ||
        _maxCost > 0;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Cari Resep Masakan'),
        actions: [
          if (hasActiveFilter)
            TextButton(
              onPressed: _clearFilters,
              child: const Text(
                'Reset',
                style: TextStyle(
                  color: AppTheme.danger,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          // Search Input Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            color: Colors.white,
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Cari resep telur, mie, tumisan, ayam...',
                    prefixIcon: const Icon(Icons.search, color: AppTheme.primary),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 18),
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 10),

                // Filter Row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // Kategori Dropdown Chip
                      _buildFilterDropdown(
                        label: 'Kategori',
                        currentValue: _selectedCategory,
                        items: RecipeData.categories,
                        onChanged: (val) {
                          setState(() {
                            _selectedCategory = val!;
                          });
                        },
                      ),
                      const SizedBox(width: 8),

                      // Biaya Max
                      _buildCostFilterChip(),
                      const SizedBox(width: 8),

                      // Waktu Max
                      _buildTimeFilterChip(),
                      const SizedBox(width: 8),

                      // Tingkat Kesulitan
                      _buildFilterDropdown(
                        label: 'Kesulitan',
                        currentValue: _selectedDifficulty,
                        items: const ['Semua', 'Mudah', 'Sedang'],
                        onChanged: (val) {
                          setState(() {
                            _selectedDifficulty = val!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Result Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Hasil Pencarian',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                Text(
                  '${results.length} Resep ditemukan',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),

          // Results List
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('🔍', style: TextStyle(fontSize: 48)),
                          const SizedBox(height: 12),
                          const Text(
                            'Resep Tidak Ditemukan',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Coba kata kunci lain atau kurangi filter untuk menemukan masakan hemat favoritmu.',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textMuted,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: _clearFilters,
                            icon: const Icon(Icons.refresh, size: 16),
                            label: const Text('Reset Pencarian'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      return RecipeCard(recipe: results[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown({
    required String label,
    required String currentValue,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    final isFiltered = currentValue != 'Semua';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isFiltered ? AppTheme.primaryLight : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isFiltered ? AppTheme.primary : const Color(0xFFE2E8F0),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: currentValue,
          isDense: true,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isFiltered ? FontWeight.bold : FontWeight.w500,
            color: isFiltered ? AppTheme.primaryDark : AppTheme.textDark,
          ),
          icon: Icon(
            Icons.keyboard_arrow_down,
            size: 16,
            color: isFiltered ? AppTheme.primaryDark : AppTheme.textMuted,
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item == 'Semua' ? '$label: Semua' : item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildCostFilterChip() {
    final isFiltered = _maxCost > 0;
    return InkWell(
      onTap: () {
        setState(() {
          if (_maxCost == 0) {
            _maxCost = 10000;
          } else if (_maxCost == 10000) {
            _maxCost = 15000;
          } else {
            _maxCost = 0;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isFiltered ? AppTheme.budgetGreenLight : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isFiltered ? AppTheme.budgetGreen : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.monetization_on_outlined,
              size: 14,
              color: isFiltered ? AppTheme.budgetGreen : AppTheme.textMuted,
            ),
            const SizedBox(width: 4),
            Text(
              _maxCost == 0
                  ? 'Biaya: Bebas'
                  : 'Maks. Rp ${_maxCost ~/ 1000}rb',
              style: TextStyle(
                fontSize: 12,
                fontWeight: isFiltered ? FontWeight.bold : FontWeight.w500,
                color: isFiltered ? AppTheme.budgetGreen : AppTheme.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeFilterChip() {
    final isFiltered = _maxMinutes > 0;
    return InkWell(
      onTap: () {
        setState(() {
          if (_maxMinutes == 0) {
            _maxMinutes = 15;
          } else if (_maxMinutes == 15) {
            _maxMinutes = 25;
          } else {
            _maxMinutes = 0;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isFiltered ? const Color(0xFFEDE9FE) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isFiltered ? const Color(0xFF6D28D9) : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.timer_outlined,
              size: 14,
              color: isFiltered ? const Color(0xFF6D28D9) : AppTheme.textMuted,
            ),
            const SizedBox(width: 4),
            Text(
              _maxMinutes == 0
                  ? 'Waktu: Bebas'
                  : 'Maks. $_maxMinutes mnt',
              style: TextStyle(
                fontSize: 12,
                fontWeight: isFiltered ? FontWeight.bold : FontWeight.w500,
                color: isFiltered ? const Color(0xFF6D28D9) : AppTheme.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
