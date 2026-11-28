import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';
import '../widgets/recipe_card.dart';
import '../widgets/category_chip.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final Function(int) onTabChange;

  const HomeScreen({super.key, required this.onTabChange});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Semua';
  String _activeQuickFilter = 'Semua'; // Semua, kilat, murah, rice_cooker
  late Recipe _featuredRecipe;

  @override
  void initState() {
    super.initState();
    _pickDailyFeatured();
  }

  void _pickDailyFeatured() {
    final random = Random();
    _featuredRecipe = RecipeData.recipes[random.nextInt(RecipeData.recipes.length)];
  }

  List<Recipe> _getFilteredRecipes() {
    List<Recipe> list = RecipeData.recipes;

    // Filter Category
    if (_selectedCategory != 'Semua') {
      list = list.where((r) => r.category.toLowerCase() == _selectedCategory.toLowerCase()).toList();
    }

    // Quick Filter
    if (_activeQuickFilter == 'kilat') {
      list = list.where((r) => r.isQuickMeal || r.minutes <= 15).toList();
    } else if (_activeQuickFilter == 'murah') {
      list = list.where((r) => r.estimatedCost <= 10000).toList();
    } else if (_activeQuickFilter == 'rice_cooker') {
      list = list.where((r) => r.isRiceCookerFriendly).toList();
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = _getFilteredRecipes();
    final budgetRecipes = RecipeData.budgetFriendly;
    final riceCookerRecipes = RecipeData.riceCookerFriendly;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Custom Greeting Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text('🍳', style: TextStyle(fontSize: 22)),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Masak Apa Hari Ini?',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textDark,
                                  ),
                                ),
                                Text(
                                  'Sahabat Dapur Mahasiswa & Anak Kos',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        // Quick Search trigger button
                        IconButton(
                          icon: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                            ),
                            child: const Icon(Icons.search, size: 20, color: AppTheme.textDark),
                          ),
                          onPressed: () => widget.onTabChange(1), // switch to search tab
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Featured Banner "Inspirasi Hari Ini"
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RecipeDetailScreen(recipe: _featuredRecipe),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF0F766E), Color(0xFF0D9488)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primary.withAlpha(60),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withAlpha(50),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      '🌟 REKOMENDASI HARI INI',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    _featuredRecipe.name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _featuredRecipe.description,
                                    style: TextStyle(
                                      color: Colors.white.withAlpha(220),
                                      fontSize: 12,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: AppTheme.accent,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          _featuredRecipe.formattedCost,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '⏱️ ${_featuredRecipe.minutes} mnt',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(40),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                _featuredRecipe.emoji,
                                style: const TextStyle(fontSize: 36),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Quick Filter Badges
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterButton('Semua', 'Semua', Icons.grid_view),
                          _buildFilterButton('kilat', 'Kilat (< 15 mnt)', Icons.bolt),
                          _buildFilterButton('murah', 'Menu < 10 Ribu', Icons.monetization_on_outlined),
                          _buildFilterButton('rice_cooker', 'Rice Cooker', Icons.electric_bolt),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Categories Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Kategori Makanan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Category Chips Bar
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: RecipeData.categories.map((cat) {
                          return CategoryChip(
                            title: cat,
                            emoji: _getCategoryEmoji(cat),
                            isSelected: _selectedCategory == cat,
                            onTap: () {
                              setState(() {
                                _selectedCategory = cat;
                              });
                            },
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Recipes List Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedCategory == 'Semua'
                          ? 'Daftar Resep Pilihan'
                          : 'Resep Olahan $_selectedCategory',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textDark,
                      ),
                    ),
                    Text(
                      '${filteredRecipes.length} Resep',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Recipes List
            if (filteredRecipes.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      const Text('🍳', style: TextStyle(fontSize: 40)),
                      const SizedBox(height: 8),
                      const Text(
                        'Tidak ada resep yang sesuai dengan filter ini.',
                        style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return RecipeCard(recipe: filteredRecipes[index]);
                    },
                    childCount: filteredRecipes.length,
                  ),
                ),
              ),

            // Section "Menu Hemat Mahasiswa (< 10 Ribu)"
            if (_selectedCategory == 'Semua' && _activeQuickFilter == 'Semua') ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        '💰 Super Hemat (< Rp 10.000)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                      ),
                      Text(
                        'Penyelamat Dompet',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.budgetGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 160,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: budgetRecipes.take(5).length,
                    itemBuilder: (context, index) {
                      final r = budgetRecipes[index];
                      return Container(
                        width: 170,
                        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                        child: Card(
                          elevation: 1,
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => RecipeDetailScreen(recipe: r),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(r.emoji, style: const TextStyle(fontSize: 26)),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: AppTheme.budgetGreenLight,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          r.formattedCost,
                                          style: const TextStyle(
                                            color: AppTheme.budgetGreen,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Text(
                                    r.name,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.textDark,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.timer_outlined, size: 12, color: AppTheme.textMuted),
                                      const SizedBox(width: 3),
                                      Text(
                                        '${r.minutes} mnt',
                                        style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                                      ),
                                      const Spacer(),
                                      Text(
                                        r.category,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: AppTheme.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Section "Bisa Dimasak di Rice Cooker"
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        '⚡ Khusus Rice Cooker Kos',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                      ),
                      Text(
                        'Tanpa Kompor!',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFFD97706),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return RecipeCard(recipe: riceCookerRecipes[index]);
                    },
                    childCount: riceCookerRecipes.take(3).length,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(String key, String label, IconData icon) {
    final isSelected = _activeQuickFilter == key;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        avatar: Icon(
          icon,
          size: 14,
          color: isSelected ? Colors.white : AppTheme.textDark,
        ),
        label: Text(
          label,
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onSelected: (_) {
          setState(() {
            _activeQuickFilter = key;
          });
        },
      ),
    );
  }

  String _getCategoryEmoji(String cat) {
    switch (cat) {
      case 'Semua':
        return '🍽️';
      case 'Telur':
        return '🥚';
      case 'Tahu':
        return '🧈';
      case 'Tempe':
        return '🥢';
      case 'Mie':
        return '🍜';
      case 'Nasi':
        return '🍚';
      case 'Sayur':
        return '🥬';
      case 'Ayam':
        return '🍗';
      case 'Ikan':
        return '🐟';
      default:
        return '🍲';
    }
  }
}
