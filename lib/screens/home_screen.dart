import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../services/recipe_service.dart';
import '../widgets/recipe_card.dart';
import 'favorites_screen.dart';
import 'my_recipes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';
  int currentIndex = 0;

  // Actualiser les recettes après une modification
  void refreshRecipes() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Recherche par nom ou ingrédient
    final query = searchQuery.toLowerCase().trim();

    final filteredRecipes =
        RecipeService.recipes.where((recipe) {
      return recipe.name.toLowerCase().contains(query) ||
          recipe.ingredients.any(
            (ingredient) =>
                ingredient.toLowerCase().contains(query),
          );
    }).toList();

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,

        children: [
          // Page d'accueil
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // Logo TOQUÉ
                  const Row(
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        color: AppColors.primary,
                        size: 32,
                      ),

                      SizedBox(width: 8),

                      Text(
                        'TOQUÉ',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    'Que voulez-vous\ncuisiner ?',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Barre de recherche dynamique
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },

                    decoration: InputDecoration(
                      hintText: 'Rechercher une recette',

                      prefixIcon: const Icon(
                        Icons.search,
                        color: AppColors.secondaryText,
                      ),

                      filled: true,
                      fillColor: AppColors.white,

                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Titre de la liste
                  Text(
                    query.isEmpty
                        ? 'Recettes populaires'
                        : 'Résultats de recherche',

                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Affichage des recettes
                  if (filteredRecipes.isEmpty)
                    const Center(
                      child: Column(
                        children: [
                          SizedBox(height: 30),

                          Icon(
                            Icons.search_off,
                            size: 60,
                            color: AppColors.secondaryText,
                          ),

                          SizedBox(height: 15),

                          Text(
                            'Aucune recette trouvée',
                            style: TextStyle(
                              fontSize: 18,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (final recipe in filteredRecipes)
                      RecipeCard(recipe: recipe),
                ],
              ),
            ),
          ),

          // Page des favoris actualisable
          FavoritesScreen(),

          // Page des recettes personnelles
          MyRecipesScreen(
            onRecipesChanged: refreshRecipes,
          ),
        ],
      ),

      // Barre de navigation inférieure
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.secondaryText,
        backgroundColor: AppColors.white,

        selectedFontSize: 14,
        unselectedFontSize: 13,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          FocusScope.of(context).unfocus();

          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Accueil',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favoris',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            activeIcon: Icon(Icons.menu_book),
            label: 'Mes recettes',
          ),
        ],
      ),
    );
  }
}