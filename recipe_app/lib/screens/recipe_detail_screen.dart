import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'edit_recipe_screen.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  RecipeDetailScreen({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.title)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network('http://localhost:5000/uploads/${recipe.image}', errorBuilder: (context, error, stack) => Image.asset('assets/placeholder.png')),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(recipe.category, style: TextStyle(fontSize: 18)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Ingredients: ${recipe.ingredients}'),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Steps: ${recipe.steps}'),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Cooking Time: ${recipe.cookingTime} mins'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => EditRecipeScreen(recipe: recipe)),
                );
              },
              child: Text('Edit Recipe'),
            ),
          ],
        ),
      ),
    );
  }
}
