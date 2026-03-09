import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import '../widgets/recipe_item.dart';
import '../providers/favorites_manager.dart';

class FavoritesTab extends StatelessWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Favorites'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ValueListenableBuilder<List<String>>(
        valueListenable: favoritesManager.favoriteIdsNotifier,
        builder: (context, favoriteIds, _) {
          final favoriteRecipes = dummyRecipes
              .where((recipe) => favoriteIds.contains(recipe.id))
              .toList();

          if (favoriteRecipes.isEmpty) {
            return const Center(
              child: Text('You have no favorites yet - start adding some!'),
            );
          }

          return ListView.builder(
            itemCount: favoriteRecipes.length,
            itemBuilder: (ctx, index) {
              return RecipeItem(recipe: favoriteRecipes[index]);
            },
          );
        },
      ),
    );
  }
}
