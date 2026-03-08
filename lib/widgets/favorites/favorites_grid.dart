import 'package:flutter/material.dart';
import '../../data/models/recipe.dart';
import 'favorite_recipe_card.dart';

class FavoritesGrid extends StatelessWidget {
  final List<Recipe> recipes;
  final void Function(String recipeId) onRemoved;
  final VoidCallback onRefresh;

  const FavoritesGrid({
    super.key,
    required this.recipes,
    required this.onRemoved,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.57,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return FavoriteRecipeCard(
          recipe: recipe,
          onRemoveFavorite: () => onRemoved(recipe.id),
          onBackRefresh: onRefresh,
        );
      },
    );
  }
}
