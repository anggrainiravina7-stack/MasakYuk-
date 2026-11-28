import 'package:material_ui/material_ui.dart';
import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';
import '../widgets/recipe_card.dart';

class CategoryRecipesScreen extends StatefulWidget {
  final String category;

  const CategoryRecipesScreen({super.key, required this.category});

  @override
  State<CategoryRecipesScreen> createState() => _CategoryRecipesScreenState();
}

class _CategoryRecipesScreenState extends State<CategoryRecipesScreen> {
  String _sortBy = 'rekomendasi'; // rekomendasi, termurah, tercepat

  @override
  Widget build(BuildContext context) {
    List<Recipe> recipes = RecipeData.recipes.where((r) {
      if (widget.category == 'Semua') return true;
      return r.category.toLowerCase() == widget.category.toLowerCase();
    }).toList();

    // Sorting
    if (_sortBy == 'termurah') {
      recipes.sort((a, b) => a.estimatedCost.compareTo(b.estimatedCost));
    } else if (_sortBy == 'tercepat') {
      recipes.sort((a, b) => a.minutes.compareTo(b.minutes));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Olahan ${widget.category}'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort, color: AppTheme.textDark),
            tooltip: 'Urutkan',
            initialValue: _sortBy,
            onSelected: (val) {
              setState(() {
                _sortBy = val;
              });
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'rekomendasi',
                child: Text('Rekomendasi Utama'),
              ),
              PopupMenuItem(
                value: 'termurah',
                child: Text('Paling Hemat (Termurah)'),
              ),
              PopupMenuItem(
                value: 'tercepat',
                child: Text('Paling Cepat Matang'),
              ),
            ],
          ),
        ],
      ),
      body: recipes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🥣', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada resep untuk kategori ${widget.category}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppTheme.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                return RecipeCard(recipe: recipes[index]);
              },
            ),
    );
  }
}
