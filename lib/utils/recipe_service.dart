import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recipe_model.dart';

class RecipeService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Recipe>> getRecipes() {
    return FirebaseFirestore.instance
        .collection('recipes')
        .snapshots()
        .map(
          
          (snapshot) => snapshot.docs
              .map((doc) => Recipe.fromFirestore(doc.data()))
              .toList(),
        );
  }
}
