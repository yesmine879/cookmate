// lib/data/models/recipe.dart
import 'package:hive/hive.dart';

part 'recipe.g.dart';

@HiveType(typeId: 0)
class Recipe extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String imagePath;

  @HiveField(3)
  List<String> ingredients;

  @HiveField(4)
  List<String> steps;

  @HiveField(5)
  int prepTime;

  @HiveField(6)
  String difficulty;

  @HiveField(7)
  String category;

  @HiveField(8)
  List<String> tags;

  @HiveField(9)
  bool isFavorite;

  /// propriétaire de la recette (email)
  @HiveField(10)
  String? userId;

  Recipe({
    required this.id,
    required this.title,
    required this.imagePath,
    required this.ingredients,
    required this.steps,
    required this.prepTime,
    required this.difficulty,
    required this.category,
    this.tags = const [],
    this.isFavorite = false,
    this.userId,
  });

  Recipe copyWith({
    String? id,
    String? title,
    String? imagePath,
    List<String>? ingredients,
    List<String>? steps,
    int? prepTime,
    String? difficulty,
    String? category,
    List<String>? tags,
    bool? isFavorite,
    String? userId,
  }) {
    return Recipe(
      id: id ?? this.id,
      title: title ?? this.title,
      imagePath: imagePath ?? this.imagePath,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      prepTime: prepTime ?? this.prepTime,
      difficulty: difficulty ?? this.difficulty,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
      userId: userId ?? this.userId,
    );
  }
}
