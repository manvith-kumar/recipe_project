import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../models/recipe.dart';
import '../services/api_service.dart';

class EditRecipeScreen extends StatefulWidget {
  final Recipe recipe;
  EditRecipeScreen({required this.recipe});
  @override
  State<EditRecipeScreen> createState() => _EditRecipeScreenState();
}

class _EditRecipeScreenState extends State<EditRecipeScreen> {
  late TextEditingController titleController;
  late TextEditingController ingredientsController;
  late TextEditingController stepsController;
  late TextEditingController cookingTimeController;
  late TextEditingController categoryController;
  File? _imageFile;
  final picker = ImagePicker();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.recipe.title);
    ingredientsController = TextEditingController(
      text: widget.recipe.ingredients,
    );
    stepsController = TextEditingController(text: widget.recipe.steps);
    cookingTimeController = TextEditingController(
      text: widget.recipe.cookingTime.toString(),
    );
    categoryController = TextEditingController(text: widget.recipe.category);
  }

  Future<void> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null)
      setState(() {
        _imageFile = File(pickedFile.path);
      });
  }

  Future<void> updateRecipe() async {
    setState(() => loading = true);
    await ApiService.editRecipe(
      id: widget.recipe.id,
      title: titleController.text,
      ingredients: ingredientsController.text,
      steps: stepsController.text,
      cookingTime: int.tryParse(cookingTimeController.text) ?? 0,
      category: categoryController.text,
      imageFile: _imageFile,
      token: null, // Replace with token if authentication is implemented
    );
    setState(() => loading = false);
    Navigator.pop(context);
  }

  Future<void> deleteRecipe() async {
    setState(() => loading = true);
    await ApiService.deleteRecipe(widget.recipe.id, token: null);
    setState(() => loading = false);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Recipe')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: ingredientsController,
              decoration: InputDecoration(labelText: 'Ingredients'),
            ),
            TextField(
              controller: stepsController,
              decoration: InputDecoration(labelText: 'Steps'),
            ),
            TextField(
              controller: cookingTimeController,
              decoration: InputDecoration(labelText: 'Cooking Time (min)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: categoryController,
              decoration: InputDecoration(labelText: 'Category'),
            ),
            SizedBox(height: 10),
            _imageFile != null
                ? Image.file(_imageFile!, height: 100)
                : Image.network(
                    'http://localhost:5000/uploads/${widget.recipe.image}',
                    height: 100,
                  ),
            TextButton.icon(
              icon: Icon(Icons.image),
              label: Text('Change Image'),
              onPressed: pickImage,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : updateRecipe,
              child: loading
                  ? CircularProgressIndicator()
                  : Text('Update Recipe'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : deleteRecipe,
              child: loading
                  ? CircularProgressIndicator()
                  : Text('Delete Recipe'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
