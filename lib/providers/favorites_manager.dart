import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesManager {
  static final FavoritesManager _instance = FavoritesManager._internal();
  factory FavoritesManager() => _instance;
  FavoritesManager._internal();

  final ValueNotifier<List<String>> favoriteIdsNotifier = ValueNotifier([]);
  static const String _key = 'favorite_recipe_ids';

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = prefs.getStringList(_key) ?? [];
    favoriteIdsNotifier.value = ids;
  }

  Future<void> toggleFavorite(String recipeId) async {
    final prefs = await SharedPreferences.getInstance();
    final currentIds = List<String>.from(favoriteIdsNotifier.value);

    if (currentIds.contains(recipeId)) {
      currentIds.remove(recipeId);
    } else {
      currentIds.add(recipeId);
    }

    favoriteIdsNotifier.value = currentIds;
    await prefs.setStringList(_key, currentIds);
  }

  bool isFavorite(String recipeId) {
    return favoriteIdsNotifier.value.contains(recipeId);
  }
}

final favoritesManager = FavoritesManager();
