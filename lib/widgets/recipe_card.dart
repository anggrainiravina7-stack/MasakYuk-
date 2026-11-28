import 'package:material_ui/material_ui.dart';
import '../models/recipe.dart';
import '../services/favorites_service.dart';
import '../theme/app_theme.dart';
import '../screens/recipe_detail_screen.dart';
import 'budget_badge.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final bool isCompact;

  const RecipeCard({
    super.key,
    required this.recipe,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: FavoritesService(),
      builder: (context, _) {
        final isFav = FavoritesService().isFavorite(recipe.id);

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeDetailScreen(recipe: recipe),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Emoji Visual Avatar Container
                  Hero(
                    tag: 'recipe-avatar-${recipe.id}',
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: _getCategoryColor(recipe.category).withAlpha(35),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _getCategoryColor(recipe.category).withAlpha(60),
                          width: 1.5,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        recipe.emoji,
                        style: const TextStyle(fontSize: 34),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Recipe Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Tags & Favorite Button
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                              decoration: BoxDecoration(
                                color: _getCategoryColor(recipe.category).withAlpha(25),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                recipe.category,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: _getCategoryColor(recipe.category),
                                ),
                              ),
                            ),
                            if (recipe.isRiceCookerFriendly) ...[
                              const SizedBox(width: 6),
                              const BudgetBadge(
                                text: 'Rice Cooker',
                                icon: Icons.electric_bolt,
                                backgroundColor: Color(0xFFFEF3C7),
                                textColor: Color(0xFFB45309),
                              ),
                            ],
                            const Spacer(),
                            IconButton(
                              icon: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                color: isFav ? AppTheme.danger : AppTheme.textMuted,
                                size: 22,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              onPressed: () {
                                FavoritesService().toggleFavorite(recipe.id);
                                ScaffoldMessenger.of(context).clearSnackBars();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isFav
                                          ? 'Dihapus dari favorit'
                                          : 'Disimpan ke favorit! ❤️',
                                    ),
                                    duration: const Duration(seconds: 1),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        // Title
                        Text(
                          recipe.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),

                        // Short description
                        Text(
                          recipe.description,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textMuted,
                            height: 1.25,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),

                        // Cost & Quick Stats
                        Row(
                          children: [
                            BudgetBadge(
                              text: recipe.formattedCost,
                              icon: Icons.monetization_on_outlined,
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.schedule, size: 13, color: AppTheme.textMuted),
                            const SizedBox(width: 3),
                            Text(
                              '${recipe.minutes} mnt',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.textMuted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.signal_cellular_alt, size: 13, color: AppTheme.textMuted),
                            const SizedBox(width: 3),
                            Text(
                              recipe.difficulty,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppTheme.textMuted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Telur':
        return const Color(0xFFD97706);
      case 'Tahu':
        return const Color(0xFFCA8A04);
      case 'Tempe':
        return const Color(0xFFB45309);
      case 'Mie':
        return const Color(0xFFE11D48);
      case 'Nasi':
        return const Color(0xFF0284C7);
      case 'Sayur':
        return const Color(0xFF16A34A);
      case 'Ayam':
        return const Color(0xFFEA580C);
      case 'Ikan':
        return const Color(0xFF0D9488);
      default:
        return AppTheme.primary;
    }
  }
}
