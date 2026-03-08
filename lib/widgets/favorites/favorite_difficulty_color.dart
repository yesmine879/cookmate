import 'package:flutter/material.dart';

Color favoriteDifficultyColor(String difficulty) {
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
