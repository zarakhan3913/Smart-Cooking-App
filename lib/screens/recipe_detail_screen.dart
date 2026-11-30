import 'package:flutter/material.dart';
import '../models/recipe_model.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: SingleChildScrollView(
        // ⭐ important
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            Hero(
              tag: recipe.name,
              child: Image.network(
                recipe.image,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image, size: 100),
              ),
            ),

            const SizedBox(height: 20),

            // INGREDIENTS
            Text('Ingredients:', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),

            ...recipe.ingredients.map((i) => Text("• $i")),

            const SizedBox(height: 25),

            // STEPS ⭐⭐
            Text('Steps:', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),

            ...recipe.steps.asMap().entries.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text("${entry.key + 1}. ${entry.value}"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
