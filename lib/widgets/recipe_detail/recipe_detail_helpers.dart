// lib/widgets/recipe_detail/recipe_detail_helpers.dart
import 'dart:io';
import 'package:flutter/material.dart';
import '../../data/models/recipe.dart';
import '../../screens/guided_cooking_screen.dart';

class RecipeDetailHelpers {
  static Widget buildRecipeImage(BuildContext context, Recipe recipe) {
    if (recipe.imagePath.startsWith('/')) {
      return Image.file(
        File(recipe.imagePath),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _defaultImage(context),
      );
    }
    return Image.asset(
      recipe.imagePath,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _defaultImage(context),
    );
  }

  static Widget _defaultImage(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? const Color(0xFF8A6FFF) : const Color(0xFF6B4EFF);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryColor.withOpacity(0.3), primaryColor.withOpacity(0.1)],
        ),
      ),
      child: Center(
        child: Icon(Icons.restaurant, size: 120, color: primaryColor),
      ),
    );
  }

  static Color getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'facile':
        return Colors.green;
      case 'moyen':
        return Colors.orange;
      case 'difficile':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  static IconData getTagIcon(String tag) {
    final lower = tag.toLowerCase();
    if (lower.contains('rapide') || lower.contains('quick')) return Icons.flash_on;
    if (lower.contains('santé') || lower.contains('healthy')) return Icons.favorite;
    if (lower.contains('végétarien') || lower.contains('vegetarian')) return Icons.eco;
    if (lower.contains('piquant') || lower.contains('spicy')) return Icons.local_fire_department;
    if (lower.contains('dessert') || lower.contains('sweet')) return Icons.cake;
    return Icons.label;
  }

  static void goToGuidedCooking(BuildContext context, Recipe recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => GuidedCookingScreen(recipe: recipe)),
    );
  }
}
