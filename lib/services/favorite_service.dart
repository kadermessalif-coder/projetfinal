import 'package:flutter/material.dart';

class FavoriteService {
  static final ValueNotifier<Set<int>> favoriteIds =
      ValueNotifier<Set<int>>({});

  // Vérifier si une recette est dans les favoris
  static bool isFavorite(int id) {
    return favoriteIds.value.contains(id);
  }

  // Ajouter ou retirer une recette
  static void toggleFavorite(int id) {
    final updatedFavorites = Set<int>.from(
      favoriteIds.value,
    );

    if (updatedFavorites.contains(id)) {
      updatedFavorites.remove(id);
    } else {
      updatedFavorites.add(id);
    }

    favoriteIds.value = updatedFavorites;
  }

  // Vider les favoris
  static void clearFavorites() {
    favoriteIds.value = {};
  }
}