import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../utils/app_colors.dart';
import 'preparation_screen.dart';

class IngredientsScreen extends StatefulWidget {
  final Recipe recipe;

  const IngredientsScreen({
    super.key,
    required this.recipe,
  });

  @override
  State<IngredientsScreen> createState() =>
      _IngredientsScreenState();
}

class _IngredientsScreenState extends State<IngredientsScreen> {
  late List<bool> selectedIngredients;

  @override
  void initState() {
    super.initState();

    selectedIngredients = List.filled(
      widget.recipe.ingredients.length,
      false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.recipe.ingredients.length;

    final selected =
        selectedIngredients.where((item) => item).length;

    final progress = total == 0 ? 0.0 : selected / total;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          'Mes ingrédients',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.recipe.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Cochez les ingrédients que vous avez préparés.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.secondaryText,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              '$selected / $total ingrédients préparés',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              color: AppColors.primary,
              backgroundColor: AppColors.lightOrange,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 25),

            for (int i = 0; i < total; i++)
              Container(
                margin: const EdgeInsets.only(bottom: 12),

                decoration: BoxDecoration(
                  color: selectedIngredients[i]
                      ? AppColors.lightOrange
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),

                child: CheckboxListTile(
                  value: selectedIngredients[i],
                  activeColor: AppColors.primary,
                  controlAffinity:
                      ListTileControlAffinity.leading,

                  title: Text(
                    widget.recipe.ingredients[i],
                    style: TextStyle(
                      fontSize: 16,
                      decoration: selectedIngredients[i]
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  onChanged: (value) {
                    setState(() {
                      selectedIngredients[i] = value ?? false;
                    });
                  },
                ),
              ),

            const SizedBox(height: 20),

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
                  setState(() {
                    selectedIngredients =
                        List.filled(total, true);
                  });
                },

                icon: const Icon(Icons.check_circle),

                label: const Text(
                  'Tout sélectionner',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(
                    color: AppColors.primary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                onPressed: () {
                  setState(() {
                    selectedIngredients =
                        List.filled(total, false);
                  });
                },

                icon: const Icon(Icons.refresh),

                label: const Text(
                  'Réinitialiser',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 20),

            if (total > 0 && selected == total)
              const Center(
                child: Text(
                  'Tous les ingrédients sont prêts !',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // Navigation vers la préparation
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          PreparationScreen(
                        recipe: widget.recipe,
                      ),
                    ),
                  );
                },

                icon: const Icon(Icons.play_arrow),

                label: const Text(
                  'Commencer la recette',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}