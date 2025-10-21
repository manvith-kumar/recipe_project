import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback? onTap;

  RecipeCard({required this.recipe, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(recipe.title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              SizedBox(height: 8),
              if (recipe.category.isNotEmpty)
                Text("Category: ${recipe.category}",
                    style: TextStyle(fontSize: 14)),
              if (recipe.cookingTime > 0)
                Text("Cooking Time: ${recipe.cookingTime} min",
                    style: TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }
}
