import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import 'recipe_list_screen.dart';
import '../utils/recipe_service.dart'; // utils → services

class IngredientScreen extends StatefulWidget {
  const IngredientScreen({super.key});
  @override
  _IngredientScreenState createState() => _IngredientScreenState();
}

class _IngredientScreenState extends State<IngredientScreen> {
  List<String> selectedIngredients = [];
  final RecipeService recipeService = RecipeService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recipes by Ingredients')),
      body: StreamBuilder<List<Recipe>>(
        stream: recipeService.getRecipes(),
        builder: (context, snapshot) {
          // ✅ Yahan hi print karo
          print("Snapshot has data: ${snapshot.hasData}");
          print("Docs count: ${snapshot.data?.length ?? 0}");
          snapshot.data?.forEach(
            (r) => print("Recipe: ${r.name}, Ingredients: ${r.ingredients}"),
          );

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final recipes = snapshot.data!;
          final Set<String> allIngredients = {};

          for (var recipe in recipes) {
            allIngredients.addAll(recipe.ingredients);
          }
          print("Recipes count: ${recipes.length}");

          final ingredientList = allIngredients.toList()..sort();

          final filteredRecipes = recipes.where((recipe) {
            List<String> recipeIngredients = recipe.ingredients
                .map((e) => e.toLowerCase().trim())
                .toList();

            return selectedIngredients.every(
              (item) => recipeIngredients.contains(item.toLowerCase()),
            );
          }).toList();

          return Column(
            children: [
              if (ingredientList.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'No ingredients found in database',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              Wrap(
                spacing: 6,
                children: ingredientList.map((ingredient) {
                  final isSelected = selectedIngredients.contains(ingredient);

                  return ChoiceChip(
                    label: Text(ingredient),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          selectedIngredients.add(ingredient);
                        } else {
                          selectedIngredients.remove(ingredient);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              Expanded(child: RecipeListScreen(recipes: filteredRecipes)),
            ],
          );
        },
      ),
    );
  }
}
