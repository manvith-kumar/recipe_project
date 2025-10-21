import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:5000/api';

  static Future<List<Recipe>> fetchRecipes() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/recipes'));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => Recipe.fromJson(e)).toList();
      } else {
        print('⚠️ Fetch failed: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('❌ Error fetching recipes: $e');
      return [];
    }
  }

  static Future<void> addRecipe({
    required String title,
    required String ingredients,
    required String steps,
    required int cookingTime,
    required String category,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/recipes'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'ingredients': ingredients,
        'steps': steps,
        'cookingTime': cookingTime,
        'category': category,
      }),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to add recipe');
    }
  }
}
