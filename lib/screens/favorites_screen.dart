import 'package:flutter/material.dart';
import '../models/recipe.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Recipe> recipes;

  FavoritesScreen({required this.recipes});

  @override
  Widget build(BuildContext context) {
    final favorites = recipes.where((r) => r.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Favorite Recipes')),
      body: favorites.isEmpty
          ? Center(child: Text('No favorites yet'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(favorites[index].name),
                );
              },
            ),
    );
  }
}
