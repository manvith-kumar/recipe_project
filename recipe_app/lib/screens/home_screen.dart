import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/recipe.dart';
import '../widgets/recipe_card.dart';
import 'add_recipe_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Recipe> recipes = [];
  bool loading = true;

  Future<void> fetchRecipes() async {
    setState(() => loading = true);
    try {
      recipes = await ApiService.fetchRecipes();
    } catch (e) {
      recipes = [];
    }
    setState(() => loading = false);
  }

  @override
  void initState() {
    super.initState();
    fetchRecipes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cookify Recipes')),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : recipes.isEmpty
              ? Center(child: Text('No recipes available.'))
              : GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2),
                  itemCount: recipes.length,
                  itemBuilder: (context, i) => RecipeCard(recipe: recipes[i]),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddRecipeScreen()),
          );
          if (result == true) {
            await fetchRecipes();
          }
        },
        child: Icon(Icons.add), // "+" icon always
        tooltip: 'Add Recipe',
      ),
    );
  }
}
