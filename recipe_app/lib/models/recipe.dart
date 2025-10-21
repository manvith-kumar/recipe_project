class Recipe {
  final int id;
  final String title;
  final String ingredients;
  final String steps;
  final int cookingTime;
  final String category;
  final int? userId;

  Recipe({
    required this.id,
    required this.title,
    required this.ingredients,
    required this.steps,
    required this.cookingTime,
    required this.category,
    this.userId,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      ingredients: json['ingredients'] ?? '',
      steps: json['steps'] ?? '',
      cookingTime: json['cookingTime'] ?? 0,
      category: json['category'] ?? '',
      userId: json['userId'],
    );
  }
}
