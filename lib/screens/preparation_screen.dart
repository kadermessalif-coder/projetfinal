import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../utils/app_colors.dart';
import 'timer_screen.dart';

class PreparationScreen extends StatefulWidget {
  final Recipe recipe;

  const PreparationScreen({
    super.key,
    required this.recipe,
  });

  @override
  State<PreparationScreen> createState() =>
      _PreparationScreenState();
}

class _PreparationScreenState extends State<PreparationScreen> {
  int currentStep = 0;

  void nextStep() {
    if (currentStep < widget.recipe.steps.length - 1) {
      setState(() {
        currentStep++;
      });
    } else {
      showCompletionDialog();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    }
  }

  void showCompletionDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Félicitations !'),

          content: const Text(
            'Vous avez terminé la préparation de votre recette. '
            'Bon appétit !',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();

                Navigator.of(context).popUntil(
                  (route) => route.isFirst,
                );
              },

              child: const Text('Retour à l’accueil'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final totalSteps = recipe.steps.length;

    if (totalSteps == 0) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Préparation'),
        ),
        body: const Center(
          child: Text('Aucune étape disponible.'),
        ),
      );
    }

    final progress = (currentStep + 1) / totalSteps;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,

        title: const Text(
          'Préparation',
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
              recipe.name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Étape ${currentStep + 1} / $totalSteps',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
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

            ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Image.asset(
                recipe.image,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const Icon(
                    Icons.restaurant_menu,
                    size: 32,
                    color: AppColors.primary,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    recipe.steps[currentStep],
                    style: const TextStyle(
                      fontSize: 20,
                      height: 1.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Accès au minuteur
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightOrange,
                  foregroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const TimerScreen(),
                    ),
                  );
                },

                icon: const Icon(Icons.timer_outlined),

                label: const Text(
                  'Ouvrir le minuteur',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      minimumSize: const Size(0, 55),
                      side: const BorderSide(
                        color: AppColors.primary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onPressed:
                        currentStep == 0 ? null : previousStep,

                    child: const Text(
                      'Précédent',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      minimumSize: const Size(0, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onPressed: nextStep,

                    child: Text(
                      currentStep == totalSteps - 1
                          ? 'Terminer'
                          : 'Suivant',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}