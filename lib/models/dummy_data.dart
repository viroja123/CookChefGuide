import 'package:flutter/material.dart';

class Category {
  final String id;
  final String title;
  final String imageUrl;
  final Color color;

  const Category({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.color = Colors.orange,
  });
}

class Recipe {
  final String id;
  final List<String> categories;
  final String title;
  final String imageUrl;
  final int duration;
  final String complexity;
  final String affordability;
  final List<String> ingredients;
  final List<String> steps;

  const Recipe({
    required this.id,
    required this.categories,
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.complexity,
    required this.affordability,
    required this.ingredients,
    required this.steps,
  });
}

const dummyCategories = [
  Category(
    id: 'c1',
    title: 'Italian',
    imageUrl: 'assets/images/home_Italian.jpg',
    color: Colors.purple,
  ),
  Category(
    id: 'c2',
    title: 'Quick & Easy',
    imageUrl: 'assets/images/home_QuickAndEasy.jpg',
    color: Colors.red,
  ),
  Category(
    id: 'c3',
    title: 'Hamburgers',
    imageUrl: 'assets/images/home_Hamburgers.jpg',
    color: Colors.orange,
  ),
  Category(
    id: 'c4',
    title: 'German',
    imageUrl: 'assets/images/home_German.jpg',
    color: Colors.amber,
  ),
  Category(
    id: 'c5',
    title: 'Asian',
    imageUrl: 'assets/images/home_Asian.jpg',
    color: Colors.blue,
  ),
  Category(
    id: 'c6',
    title: 'French',
    imageUrl: 'assets/images/home_French.jpg',
    color: Colors.indigo,
  ),
  Category(
    id: 'c7',
    title: 'Summer',
    imageUrl: 'assets/images/home_Summer.jpg',
    color: Colors.lightGreen,
  ),
  Category(
    id: 'c8',
    title: 'Breakfast',
    imageUrl: 'assets/images/home_Breakfast.jpg',
    color: Colors.teal,
  ),
];

const dummyRecipes = [
  Recipe(
    id: 'm1',
    categories: ['c1', 'c2'],
    title: 'Spaghetti Tomato Sauce',
    affordability: 'Affordable',
    complexity: 'Simple',
    imageUrl: 'assets/images/recipes_spaghettiTomatoSauce.jpg',
    duration: 20,
    ingredients: [
      '4 Tomatoes',
      '1 Tablespoon of Olive Oil',
      '1 Onion',
      '250g Spaghetti',
      'Spices',
      'Cheese',
    ],
    steps: [
      'Cut the tomatoes and the onion into small pieces.',
      'Boil some water - add salt to it once it boils.',
      'Put the spaghetti into the boiling water.',
      'In the meantime, heat up some olive oil and add the cut onion.',
      'After 2 minutes, add the tomato pieces, salt, pepper.',
      'The sauce will be done once the spaghetti are.',
    ],
  ),
  Recipe(
    id: 'm2',
    categories: ['c2', 'c3'],
    title: 'Classic Hamburger',
    affordability: 'Pricey',
    complexity: 'Simple',
    imageUrl: 'assets/images/recipes_ClassicHamburger.jpg',
    duration: 45,
    ingredients: [
      '300g Hack',
      '1 Tomato',
      '1 Cucumber',
      '1 Onion',
      'Ketchup',
      '2 Burger Buns',
    ],
    steps: [
      'Form 2 patties.',
      'Fry the patties for c. 4 minutes on each side.',
      'Quickly fry the buns.',
      'Brush buns with ketchup.',
      'Serve burger with tomato, cucumber and onion.',
    ],
  ),
  Recipe(
    id: 'm3',
    categories: ['c4'],
    title: 'Wiener Schnitzel',
    affordability: 'Luxurious',
    complexity: 'Challenging',
    imageUrl: 'assets/images/recipes_wienerSchnitzel.jpg',
    duration: 60,
    ingredients: [
      '8 Veal Cutlets',
      '4 Eggs',
      '200g Bread Crumbs',
      '100g Flour',
      '300ml Butter',
      '100g Vegetable Oil',
      'Salt',
    ],
    steps: [
      'Tenderize the veal to about 2-4mm, and salt on both sides.',
      'On a flat plate, stir the eggs briefly with a fork.',
      'Lightly coat the cutlets in flour then dip into the egg, and finally, coat in breadcrumbs.',
      'Heat the butter and oil in a large pan and fry the schnitzels until golden brown on both sides.',
      'Remove, and drain on kitchen paper.',
    ],
  ),
  Recipe(
    id: 'm4',
    categories: ['c5'],
    title: 'Spicy Chicken Noodles',
    affordability: 'Affordable',
    complexity: 'Simple',
    imageUrl: 'assets/images/recipes_SpicyChikenNoodles.jpg',
    duration: 25,
    ingredients: [
      '200g Noodles',
      '150g Chicken breast',
      'Soy sauce',
      'Chili paste',
      'Spring onions',
    ],
    steps: [
      'Boil noodles according to package instructions.',
      'Slice chicken into small cubes and stir fry.',
      'Add soy sauce, chili paste, and cooked noodles.',
      'Stir everything and top with chopped spring onions.',
    ],
  ),
  Recipe(
    id: 'm5',
    categories: ['c8', 'c2', 'c7'],
    title: 'Pancakes with Berries',
    affordability: 'Affordable',
    complexity: 'Simple',
    imageUrl: 'assets/images/recipes_PancakesWithBerries.jpg',
    duration: 15,
    ingredients: [
      '1 cup Flour',
      '1 cup Milk',
      '1 Egg',
      'Maple syrup',
      'Mixed fresh berries',
    ],
    steps: [
      'Mix flour, milk, and egg to form a smooth batter.',
      'Heat a pan and pour small circles of batter.',
      'Flip when bubbles form on the surface.',
      'Serve warm with syrup and fresh berries.',
    ],
  ),
  Recipe(
    id: 'm6',
    categories: ['c6'],
    title: 'Chocolate Souffle',
    affordability: 'Luxurious',
    complexity: 'Hard',
    imageUrl: 'assets/images/recipes_ChocolateSouffle.jpg',
    duration: 45,
    ingredients: ['100g Dark chocolate', '3 Eggs', '50g Sugar', '10g Butter'],
    steps: [
      'Melt the chocolate with the butter.',
      'Separate the eggs, mix egg yolks with chocolate.',
      'Beat egg whites with sugar until stiff.',
      'Gently fold the egg whites into the chocolate mixture.',
      'Bake in a preheated oven at 200°C for 15 mins.',
    ],
  ),
  Recipe(
    id: 'm7',
    categories: ['c7', 'c2'],
    title: 'Fresh Summer Salad',
    affordability: 'Affordable',
    complexity: 'Simple',
    imageUrl: 'assets/images/recipes_freshSummerSalad.jpg',
    duration: 10,
    ingredients: [
      'Mixed greens',
      'Cherry tomatoes',
      'Cucumber',
      'Olive oil',
      'Balsamic vinegar',
      'Feta cheese',
    ],
    steps: [
      'Wash and chop the vegetables.',
      'Throw everything into a large salad bowl.',
      'Toss with olive oil and vinegar.',
      'Sprinkle crumbled feta cheese on top.',
    ],
  ),
];
