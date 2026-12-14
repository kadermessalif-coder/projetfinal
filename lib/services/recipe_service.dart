import '../models/recipe.dart';

class RecipeService {
  static final List<Recipe> recipes = [
    Recipe(
      id: 1,
      name: 'Pâtes crémeuses au poulet',
      description: 'Des pâtes savoureuses avec une sauce crémeuse.',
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
        'Faire revenir le poulet et l’oignon.',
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
}