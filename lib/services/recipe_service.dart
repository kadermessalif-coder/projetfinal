import '../models/recipe.dart';
import 'favorite_service.dart';

class RecipeService {
  static int _nextId = 3;

  static final List<Recipe> recipes = [
    Recipe(
      id: 1,
      name: 'Pâtes crémeuses au poulet',
      description:
          'Des pâtes savoureuses avec une sauce crémeuse.',
      image: 'assets/images/pates.png',
      duration: 30,
      category: 'Plat principal',

      ingredients: [
        '200 g de pâtes',
        '200 g de poulet',
        '20 cl de crème fraîche',
        '1 oignon',
        'Sel et poivre',
      ],

      steps: [
        'Faire cuire les pâtes.',
        'Découper le poulet et émincer l’oignon.',
        'Faire cuire le poulet à cœur avec l’oignon.',
        'Ajouter la crème fraîche.',
        'Mélanger avec les pâtes et servir.',
      ],
    ),

    Recipe(
      id: 2,
      name: 'Salade méditerranéenne',
      description: 'Une salade fraîche, légère et colorée.',
      image: 'assets/images/salade.png',
      duration: 15,
      category: 'Salade',

      ingredients: [
        '2 tomates',
        '1 concombre',
        '100 g de feta',
        '50 g d’olives',
        'Huile d’olive',
      ],

      steps: [
        'Laver les légumes.',
        'Découper les tomates et le concombre.',
        'Ajouter la feta et les olives.',
        'Assaisonner avec de l’huile d’olive.',
        'Mélanger et servir.',
      ],
    ),
  ];

  // Consulter les recettes personnelles
  static List<Recipe> getPersonalRecipes() {
    return recipes
        .where((recipe) => recipe.isPersonal)
        .toList();
  }

  // Ajouter une recette
  static void addRecipe({
    required String name,
    required String description,
    required String image,
    required int duration,
    required String category,
    required List<String> ingredients,
    required List<String> steps,
  }) {
    final newRecipe = Recipe(
      id: _nextId++,
      name: name,
      description: description,
      image: image,
      duration: duration,
      category: category,
      ingredients: ingredients,
      steps: steps,
      isPersonal: true,
    );

    recipes.add(newRecipe);
  }

  // Modifier une recette
  static bool updateRecipe(Recipe updatedRecipe) {
    final index = recipes.indexWhere(
      (recipe) =>
          recipe.id == updatedRecipe.id &&
          recipe.isPersonal,
    );

    if (index == -1 || !updatedRecipe.isPersonal) {
      return false;
    }

    recipes[index] = updatedRecipe;

    return true;
  }

  // Supprimer une recette personnelle
  static bool deleteRecipe(int id) {
    final index = recipes.indexWhere(
      (recipe) =>
          recipe.id == id && recipe.isPersonal,
    );

    if (index == -1) {
      return false;
    }

    recipes.removeAt(index);

    // Retirer également la recette des favoris
    if (FavoriteService.isFavorite(id)) {
      FavoriteService.toggleFavorite(id);
    }

    return true;
  }
}