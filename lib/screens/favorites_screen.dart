import 'package:material_ui/material_ui.dart';
import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import '../widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  final Function(int) onNavigateToHome;

  const FavoritesScreen({super.key, required this.onNavigateToHome});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: FavoritesService(),
      builder: (context, _) {
        final favIds = FavoritesService().favoriteIds;
        final List<Recipe> favoriteRecipes = RecipeData.recipes
            .where((r) => favIds.contains(r.id))
            .toList();

        return Scaffold(
          backgroundColor: AppTheme.background,
          appBar: AppBar(
            title: const Text('Resep Favorit Saya'),
            actions: [
              if (favoriteRecipes.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.delete_sweep_outlined, color: AppTheme.danger),
                  tooltip: 'Hapus Semua Favorit',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Hapus Semua Favorit?'),
                        content: const Text(
                          'Apakah kamu yakin ingin menghapus semua resep dari daftar favoritmu?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Batal'),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.danger,
                            ),
                            onPressed: () {
                              FavoritesService().clearAll();
                              Navigator.pop(ctx);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Semua favorit berhasil dihapus'),
                                  duration: Duration(seconds: 1),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            child: const Text('Hapus'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
          body: favoriteRecipes.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            color: AppTheme.dangerLight,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.favorite_border,
                            color: AppTheme.danger,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Belum Ada Resep Favorit',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Ketuk ikon hati pada resep masakan yang kamu sukai agar mudah ditemukan kembali kapan saja!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textMuted,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: () => onNavigateToHome(0),
                          icon: const Icon(Icons.explore_outlined, size: 18),
                          label: const Text('Jelajahi Resep Hemat'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: favoriteRecipes.length,
                  itemBuilder: (context, index) {
                    return RecipeCard(recipe: favoriteRecipes[index]);
                  },
                ),
        );
      },
    );
  }
}
