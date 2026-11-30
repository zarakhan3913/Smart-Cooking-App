import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../utils/recipe_service.dart';
import 'recipe_detail_screen.dart'; // Don't forget to import

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final RecipeService recipeService = RecipeService();
  double userBudget = 500;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipes by Budget')),
      body: Column(
        children: [
          // Budget Slider
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Your Budget: Rs ${userBudget.toInt()}',
                  style: const TextStyle(fontSize: 18),
                ),
                Slider(
                  min: 100,
                  max: 2000,
                  divisions: 19,
                  value: userBudget,
                  label: userBudget.toInt().toString(),
                  onChanged: (value) {
                    setState(() {
                      userBudget = value;
                    });
                  },
                ),
              ],
            ),
          ),

          // Recipe List
          Expanded(
            child: StreamBuilder<List<Recipe>>(
              stream: recipeService.getRecipes(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                // Filter recipes by budget
                final affordableRecipes = snapshot.data!
                    .where((r) => r.price <= userBudget)
                    .toList();

                if (affordableRecipes.isEmpty) {
                  return const Center(child: Text('No recipes in your budget'));
                }

                // Display recipes
                return ListView.builder(
                  itemCount: affordableRecipes.length,
                  itemBuilder: (context, index) {
                    final recipe = affordableRecipes[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: ListTile(
                        leading: recipe.image.isNotEmpty
                            ? Hero(
                                tag: recipe.name,
                                child: Image.network(
                                  recipe.image,
                                  height: 80,
                                  width: 80,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : const Icon(Icons.fastfood),
                        title: Text(recipe.name),
                        subtitle: Text('Rs ${recipe.price.toInt()}'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  RecipeDetailScreen(recipe: recipe),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
