import 'dart:io';
import 'package:flutter/material.dart';

class FavoriteRecipeImage extends StatelessWidget {
  final String imagePath;
  const FavoriteRecipeImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    final isLocal = imagePath.startsWith('/') ||
        imagePath.contains('data/') ||
        imagePath.contains('storage/');

    if (isLocal) {
      final file = File(imagePath);
      if (file.existsSync()) {
        return Image.file(file, height: 130, width: double.infinity, fit: BoxFit.cover);
      }
    }

    return Image.asset(
      imagePath,
      height: 130,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        height: 130,
        color: const Color(0xFF6B4EFF).withOpacity(0.1),
        child: const Icon(Icons.restaurant, size: 50, color: Color(0xFF6B4EFF)),
      ),
    );
  }
}
