import 'package:flutter/material.dart';
import '../models/recipe.dart';

class DetailsScreen extends StatefulWidget {
  final Recipe recipe;

  DetailsScreen({required this.recipe});

  @override
  _DetailsScreenState createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ingredients',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ...widget.recipe.ingredients
                .map((i) => Text('- $i'))
                .toList(),
            SizedBox(height: 20),
            Text(
              'Instructions',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(widget.recipe.instructions),
            SizedBox(height: 30),
            ElevatedButton.icon(
              icon: Icon(
                widget.recipe.isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
              ),
              label: Text(widget.recipe.isFavorite
                  ? 'Remove Favorite'
                  : 'Add to Favorites'),
              onPressed: () {
                setState(() {
                  widget.recipe.isFavorite = !widget.recipe.isFavorite;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
