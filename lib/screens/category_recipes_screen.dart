import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import '../widgets/recipe_item.dart';

class CategoryRecipesScreen extends StatelessWidget {
  final Category category;

  const CategoryRecipesScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final categoryRecipes = dummyRecipes.where((recipe) {
      return recipe.categories.contains(category.id);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        backgroundColor: category.color,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: categoryRecipes.length,
        itemBuilder: (ctx, index) {
          return RecipeItem(recipe: categoryRecipes[index]);
        },
      ),
    );
  }
}
