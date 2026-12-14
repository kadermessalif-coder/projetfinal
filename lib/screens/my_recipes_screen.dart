import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/recipe_service.dart';
import '../utils/app_colors.dart';
import '../widgets/recipe_card.dart';
import 'recipe_form_screen.dart';

class MyRecipesScreen extends StatelessWidget {
  final VoidCallback onRecipesChanged;

  const MyRecipesScreen({
    super.key,
    required this.onRecipesChanged,
  });

  // Ouvrir le formulaire d'ajout ou de modification
  Future<void> openForm(
    BuildContext context, {
    Recipe? recipe,
  }) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            RecipeFormScreen(recipe: recipe),
      ),
    );

    if (!context.mounted) return;

    if (result == true) {
      onRecipesChanged();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            recipe == null
                ? 'Recette ajoutée avec succès !'
                : 'Recette modifiée avec succès !',
          ),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  // Demander une confirmation avant suppression
  Future<void> confirmDelete(
    BuildContext context,
    Recipe recipe,
  ) async {
    final confirmation = await showDialog<bool>(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.white,

          icon: const Icon(
            Icons.delete_outline,
            color: Colors.red,
            size: 55,
          ),

          title: const Text(
            'Supprimer la recette ?',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            'Voulez-vous vraiment supprimer '
            '« ${recipe.name} » ?\n\n'
            'Cette action est irréversible.',
            textAlign: TextAlign.center,
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },

              child: const Text(
                'Annuler',
                style: TextStyle(
                  color: AppColors.secondaryText,
                ),
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              onPressed: () {
                Navigator.pop(dialogContext, true);
              },

              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (!context.mounted) return;

    if (confirmation == true) {
      final success =
          RecipeService.deleteRecipe(recipe.id);

      if (success) {
        onRecipesChanged();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Recette supprimée avec succès !',
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Impossible de supprimer la recette.',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final personalRecipes =
        RecipeService.getPersonalRecipes();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              'Mes recettes',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Créez, modifiez et gérez vos recettes personnelles.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.secondaryText,
              ),
            ),

            const SizedBox(height: 25),

            // Bouton d'ajout
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                onPressed: () {
                  openForm(context);
                },

                icon: const Icon(Icons.add),

                label: const Text(
                  'Ajouter une recette',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              'Nombre de recettes : ${personalRecipes.length}',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 20),

            // Affichage lorsque la liste est vide
            if (personalRecipes.isEmpty)
              const Center(
                child: Column(
                  children: [
                    SizedBox(height: 60),

                    Icon(
                      Icons.menu_book_outlined,
                      size: 85,
                      color: AppColors.secondaryText,
                    ),

                    SizedBox(height: 20),

                    Text(
                      'Aucune recette personnelle',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      'Ajoutez votre première recette.',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              )
            else
              for (final recipe in personalRecipes)
                Column(
                  children: [
                    RecipeCard(recipe: recipe),

                    Wrap(
                      spacing: 15,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,

                      children: [
                        // Bouton de modification
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                                AppColors.primary,

                            side: const BorderSide(
                              color: AppColors.primary,
                            ),
                          ),

                          onPressed: () {
                            openForm(
                              context,
                              recipe: recipe,
                            );
                          },

                          icon: const Icon(Icons.edit),

                          label: const Text('Modifier'),
                        ),

                        // Bouton de suppression
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,

                            side: const BorderSide(
                              color: Colors.red,
                            ),
                          ),

                          onPressed: () {
                            confirmDelete(
                              context,
                              recipe,
                            );
                          },

                          icon: const Icon(
                            Icons.delete_outline,
                          ),

                          label: const Text('Supprimer'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    const Divider(
                      color: AppColors.border,
                    ),

                    const SizedBox(height: 15),
                  ],
                ),
          ],
        ),
      ),
    );
  }
}