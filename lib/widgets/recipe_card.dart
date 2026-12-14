import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../utils/app_colors.dart';
import '../screens/recipe_detail_screen.dart';
import '../services/favorite_service.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const RecipeCard({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                RecipeDetailScreen(recipe: recipe),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.border,
          ),
        ),

        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),

              child: Image.asset(
                recipe.image,
                width: 85,
                height: 85,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    recipe.name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    recipe.category,
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 16,
                        color: AppColors.primary,
                      ),

                      const SizedBox(width: 5),

                      Text('${recipe.duration} min'),
                    ],
                  ),
                ],
              ),
            ),

            // Bouton des favoris
            ValueListenableBuilder<Set<int>>(
              valueListenable: FavoriteService.favoriteIds,

              builder: (context, favorites, child) {
                final isFavorite =
                    favorites.contains(recipe.id);

                return IconButton(
                  tooltip: isFavorite
                      ? 'Retirer des favoris'
                      : 'Ajouter aux favoris',

                  icon: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,

                    color: isFavorite
                        ? Colors.red
                        : AppColors.secondaryText,

                    size: 28,
                  ),

                  onPressed: () {
                    FavoriteService.toggleFavorite(
                      recipe.id,
                    );

                    ScaffoldMessenger.of(context)
                        .hideCurrentSnackBar();

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                          isFavorite
                              ? 'Recette retirée des favoris'
                              : 'Recette ajoutée aux favoris',
                        ),

                        duration: const Duration(
                          seconds: 1,
                        ),

                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}