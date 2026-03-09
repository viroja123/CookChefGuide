import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import '../widgets/recipe_item.dart';

class RecipesTab extends StatelessWidget {
  const RecipesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Recipes'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: dummyRecipes.length,
        itemBuilder: (ctx, index) {
          return RecipeItem(recipe: dummyRecipes[index]);
        },
      ),
    );
  }
}
