import 'package:flutter/material.dart';
import 'models/recipe.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(RecipeApp());
}

class RecipeApp extends StatefulWidget {
  @override
  _RecipeAppState createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {
  final List<Recipe> recipes = [
    Recipe(
      name: 'Pasta',
      ingredients: ['Pasta', 'Tomato Sauce', 'Cheese'],
      instructions: 'Boil pasta, add sauce, top with cheese.',
    ),
    Recipe(
      name: 'Omelette',
      ingredients: ['Eggs', 'Salt', 'Butter'],
      instructions: 'Beat eggs, cook in butter, fold and serve.',
    ),
    Recipe(
      name: 'Sandwich',
      ingredients: ['Bread', 'Vegetables', 'Cheese'],
      instructions: 'Assemble ingredients between bread slices.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Book',
      home: HomeScreen(
        recipes: recipes,
        onUpdate: () => setState(() {}),
      ),
    );
  }
}
