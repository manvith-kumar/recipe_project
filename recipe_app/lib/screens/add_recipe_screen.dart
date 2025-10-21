import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddRecipeScreen extends StatefulWidget {
  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final titleController = TextEditingController();
  final ingredientsController = TextEditingController();
  final stepsController = TextEditingController();
  final cookingTimeController = TextEditingController();
  final categoryController = TextEditingController();

  bool loading = false;

  void showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))
        ],
      ),
    );
  }

  Future<void> submitRecipe() async {
    final title = titleController.text.trim();

    if (title.isEmpty) {
      showError('Title is required.');
      return;
    }
    setState(() => loading = true);

    try {
      await ApiService.addRecipe(
        title: title,
        ingredients: ingredientsController.text.trim(),
        steps: stepsController.text.trim(),
        cookingTime: int.tryParse(cookingTimeController.text.trim()) ?? 0,
        category: categoryController.text.trim(),
      );
      setState(() => loading = false);
      Navigator.pop(context, true);
    } catch (e) {
      setState(() => loading = false);
      showError('Failed to add recipe: ${e.toString()}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Recipe')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: 'Title*')),
            TextField(
                controller: ingredientsController,
                decoration:
                    InputDecoration(labelText: 'Ingredients (optional)')),
            TextField(
                controller: stepsController,
                decoration: InputDecoration(labelText: 'Steps (optional)')),
            TextField(
                controller: cookingTimeController,
                decoration:
                    InputDecoration(labelText: 'Cooking time (min, optional)'),
                keyboardType: TextInputType.number),
            TextField(
                controller: categoryController,
                decoration: InputDecoration(labelText: 'Category (optional)')),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : submitRecipe,
              child: loading
                  ? SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : Text('Add Recipe'),
            ),
          ],
        ),
      ),
    );
  }
}
