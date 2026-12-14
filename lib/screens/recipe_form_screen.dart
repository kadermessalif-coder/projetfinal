import 'package:flutter/material.dart';
import '../services/recipe_service.dart';
import '../utils/app_colors.dart';

class RecipeFormScreen extends StatefulWidget {
  const RecipeFormScreen({super.key});

  @override
  State<RecipeFormScreen> createState() =>
      _RecipeFormScreenState();
}

class _RecipeFormScreenState extends State<RecipeFormScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final durationController = TextEditingController();
  final ingredientsController = TextEditingController();
  final stepsController = TextEditingController();

  String category = 'Plat principal';
  String selectedImage = 'assets/images/pates.png';

  final List<String> categories = [
    'Plat principal',
    'Entrée',
    'Salade',
    'Dessert',
    'Boisson',
    'Petit déjeuner',
    'Autre',
  ];

  // Transformer les lignes en liste
  List<String> convertToList(String text) {
    return text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  // Enregistrer la recette
  void saveRecipe() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    RecipeService.addRecipe(
      name: nameController.text.trim(),
      description: descriptionController.text.trim(),
      image: selectedImage,
      duration: int.parse(durationController.text.trim()),
      category: category,
      ingredients: convertToList(
        ingredientsController.text,
      ),
      steps: convertToList(
        stepsController.text,
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    durationController.dispose();
    ingredientsController.dispose();
    stepsController.dispose();

    super.dispose();
  }

  // Champ de formulaire réutilisable
  Widget buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: TextFormField(
        controller: controller,
        maxLines: maxLines,

        keyboardType: isNumber
            ? TextInputType.number
            : maxLines > 1
                ? TextInputType.multiline
                : TextInputType.text,

        decoration: InputDecoration(
          labelText: label,

          prefixIcon: Icon(
            icon,
            color: AppColors.primary,
          ),

          filled: true,
          fillColor: AppColors.white,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),

        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Ce champ est obligatoire';
          }

          if (isNumber) {
            final number = int.tryParse(value.trim());

            if (number == null || number <= 0) {
              return 'Entrez une durée entière positive';
            }
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,

        title: const Text(
          'Ajouter une recette',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Form(
          key: formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const Text(
                'Créer ma recette',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Remplissez les informations de votre recette.',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 25),

              buildField(
                label: 'Nom de la recette',
                controller: nameController,
                icon: Icons.restaurant_menu,
              ),

              buildField(
                label: 'Description',
                controller: descriptionController,
                icon: Icons.description_outlined,
                maxLines: 3,
              ),

              buildField(
                label: 'Durée en minutes',
                controller: durationController,
                icon: Icons.access_time,
                isNumber: true,
              ),

              // Sélection de la catégorie
              DropdownButtonFormField<String>(
                initialValue: category,

                decoration: InputDecoration(
                  labelText: 'Catégorie',
                  filled: true,
                  fillColor: AppColors.white,

                  prefixIcon: const Icon(
                    Icons.category_outlined,
                    color: AppColors.primary,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                items: categories.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),

                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      category = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 20),

              const Text(
                'Choisir une image',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 15,
                runSpacing: 15,

                children: [
                  for (final image in [
                    'assets/images/pates.png',
                    'assets/images/salade.png',
                  ])
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedImage = image;
                        });
                      },

                      child: Container(
                        padding: const EdgeInsets.all(3),

                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(15),

                          border: Border.all(
                            color: selectedImage == image
                                ? AppColors.primary
                                : AppColors.border,
                            width: 3,
                          ),
                        ),

                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(10),

                          child: Image.asset(
                            image,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 25),

              buildField(
                label: 'Ingrédients (un par ligne)',
                controller: ingredientsController,
                icon: Icons.shopping_basket_outlined,
                maxLines: 5,
              ),

              buildField(
                label: 'Étapes (une par ligne)',
                controller: stepsController,
                icon: Icons.format_list_numbered,
                maxLines: 5,
              ),

              const SizedBox(height: 10),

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

                  onPressed: saveRecipe,

                  icon: const Icon(Icons.save_outlined),

                  label: const Text(
                    'Enregistrer la recette',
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
      ),
    );
  }
}