import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class RecipeForm extends StatefulWidget {
  final String? initialTitle;
  final String? initialIngredients;
  final String? initialSteps;
  final int? initialCookingTime;
  final String? initialCategory;
  final Function(String, String, String, int, String, File?) onSubmit;
  final File? initialImage;

  RecipeForm({
    this.initialTitle,
    this.initialIngredients,
    this.initialSteps,
    this.initialCookingTime,
    this.initialCategory,
    this.initialImage,
    required this.onSubmit,
  });

  @override
  State<RecipeForm> createState() => _RecipeFormState();
}

class _RecipeFormState extends State<RecipeForm> {
  late TextEditingController titleController;
  late TextEditingController ingredientsController;
  late TextEditingController stepsController;
  late TextEditingController cookingTimeController;
  late TextEditingController categoryController;
  File? imageFile;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.initialTitle ?? '');
    ingredientsController = TextEditingController(text: widget.initialIngredients ?? '');
    stepsController = TextEditingController(text: widget.initialSteps ?? '');
    cookingTimeController = TextEditingController(
      text: widget.initialCookingTime != null ? widget.initialCookingTime.toString() : '',
    );
    categoryController = TextEditingController(text: widget.initialCategory ?? '');
    imageFile = widget.initialImage;
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) setState(() { imageFile = File(pickedFile.path); });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: titleController, decoration: InputDecoration(labelText: 'Title')),
        TextField(controller: ingredientsController, decoration: InputDecoration(labelText: 'Ingredients')),
        TextField(controller: stepsController, decoration: InputDecoration(labelText: 'Steps')),
        TextField(controller: cookingTimeController, decoration: InputDecoration(labelText: 'Cooking Time (min)'), keyboardType: TextInputType.number),
        TextField(controller: categoryController, decoration: InputDecoration(labelText: 'Category')),
        SizedBox(height: 10),
        imageFile == null
            ? Text('No image selected.')
            : Image.file(imageFile!, height: 100),
        TextButton.icon(
          icon: Icon(Icons.image),
          label: Text('Pick Image'),
          onPressed: pickImage,
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            final title = titleController.text;
            final ingredients = ingredientsController.text;
            final steps = stepsController.text;
            final time = int.tryParse(cookingTimeController.text) ?? 0;
            final category = categoryController.text;
            widget.onSubmit(title, ingredients, steps, time, category, imageFile);
          },
          child: Text('Submit'),
        ),
      ],
    );
  }
}
