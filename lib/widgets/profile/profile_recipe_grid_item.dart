// lib/widgets/profile/profile_recipe_grid_item.dart
import 'dart:io';
import 'package:flutter/material.dart';
import '../../data/models/recipe.dart';

class ProfileRecipeGridItem extends StatelessWidget {
  final Recipe recipe;
  final bool isDark;

  const ProfileRecipeGridItem({
    super.key,
    required this.recipe,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A2A) : Colors.grey[200],
        border: Border.all(
          color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
          width: 1,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildImage(),
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.more_vert, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    if (recipe.imagePath.startsWith('/')) {
      return Image.file(
        File(recipe.imagePath),
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _defaultImage(),
      );
    }
    return Image.asset(
      recipe.imagePath,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _defaultImage(),
    );
  }

  Widget _defaultImage() {
    return Container(
      color: const Color(0xFF6B4EFF).withOpacity(isDark ? 0.2 : 0.1),
      child: const Center(
        child: Icon(Icons.restaurant, size: 40, color: Color(0xFF6B4EFF)),
      ),
    );
  }
}
