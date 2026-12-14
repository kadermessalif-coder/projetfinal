import 'package:flutter/material.dart';
import '../services/favorite_service.dart';
import '../services/recipe_service.dart';
import '../utils/app_colors.dart';
import '../widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ValueListenableBuilder<Set<int>>(
        valueListenable: FavoriteService.favoriteIds,

        builder: (context, favorites, child) {
          final favoriteRecipes =
              RecipeService.recipes.where((recipe) {
            return favorites.contains(recipe.id);
          }).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.favorite,
                      color: AppColors.primary,
                      size: 32,
                    ),

                    SizedBox(width: 10),

                    Text(
                      'Mes favoris',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                const Text(
                  'Retrouvez toutes vos recettes préférées.',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.secondaryText,
                  ),
                ),

                const SizedBox(height: 25),

                Text(
                  '${favoriteRecipes.length} recette(s) enregistrée(s)',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(height: 20),

                if (favoriteRecipes.isEmpty)
                  const Center(
                    child: Column(
                      children: [
                        SizedBox(height: 80),

                        Icon(
                          Icons.favorite_border,
                          size: 90,
                          color: AppColors.secondaryText,
                        ),

                        SizedBox(height: 20),

                        Text(
                          'Aucune recette favorite',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 12),

                        Text(
                          'Cliquez sur un cœur pour ajouter une recette.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  for (final recipe in favoriteRecipes)
                    RecipeCard(recipe: recipe),
              ],
            ),
          );
        },
      ),
    );
  }
}