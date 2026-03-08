import 'package:flutter/material.dart';
import 'home_recipe_card.dart';

class PopularRecipesCarousel extends StatelessWidget {
  final List recipes;
  const PopularRecipesCarousel({super.key, required this.recipes});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return HomeRecipeCard(recipe: recipes[index]);
        },
      ),
    );
  }
}
