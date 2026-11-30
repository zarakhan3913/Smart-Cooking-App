class Recipe {
  final String name;
  final List<String> ingredients;
  final List<String> steps;
  final String cuisine;
  final String image;
  final double price;

  Recipe({
    required this.name,
    required this.ingredients,
    required this.steps,
    required this.cuisine,
    required this.image,
    required this.price,
  });

  factory Recipe.fromFirestore(Map<String, dynamic> data) {
    return Recipe(
      name: data['name'] ?? '',
      ingredients: List<String>.from(
        (data['ingredients'] ?? []).map(
          (e) => e.toString().toLowerCase().trim(),
        ),
      ),
      steps: List<String>.from((data['steps'] ?? []).map((e) => e.toString())),
      cuisine: data['cuisine'] ?? '',
      image: data['image'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
    );
  }
}
