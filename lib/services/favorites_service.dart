import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesService {
  static final SharedPreferencesAsync _prefs =
      SharedPreferencesAsync();

  static const String _key = 'favorite_meals';

  static final ValueNotifier<List<Meal>> favorites =
      ValueNotifier<List<Meal>>([]);

  // Load saved favorite meals
  static Future<void> loadFavorites() async {
    final savedMeals =
        await _prefs.getStringList(_key) ?? [];

    favorites.value = savedMeals
        .map((item) => Meal.fromJson(jsonDecode(item)))
        .toList();
  }

  // Check if a meal is already a favorite
  static bool isFavorite(String id) {
    return favorites.value.any((meal) => meal.id == id);
  }

  // Add or remove a favorite meal
  static Future<void> toggleFavorite(Meal meal) async {
    final updated = List<Meal>.from(favorites.value);

    if (isFavorite(meal.id)) {
      updated.removeWhere((item) => item.id == meal.id);
    } else {
      updated.add(meal);
    }

    favorites.value = updated;

    await saveFavorites();
  }

  // Save favorite meals locally
  static Future<void> saveFavorites() async {
    final savedMeals = favorites.value.map((meal) {
      return jsonEncode({
        'idMeal': meal.id,
        'strMeal': meal.name,
        'strMealThumb': meal.image,
        'strCategory': meal.category,
      });
    }).toList();

    await _prefs.setStringList(_key, savedMeals);
  }
}