import 'package:hive_flutter/hive_flutter.dart';
import 'dummy_data.dart';
import 'models/recipe.dart';

class HiveService {
  static const String builtInRecipesBoxName = 'builtin_recipes';
  static const String userRecipesBoxName = 'user_recipes';
  static const String favoriteBoxName = 'favorites';
  static const String ingredientsBoxName = 'user_ingredients';

  static late Box<Recipe> builtInRecipeBox;
  static late Box<Recipe> userRecipeBox;
  static late Box favoriteBox;
  static late Box ingredientsBox;

  static bool _isInitialized = false;

  static Future<void> init() async {
    if (_isInitialized) return;

    //Ouverture des Box
    builtInRecipeBox = await Hive.openBox<Recipe>(builtInRecipesBoxName);
    userRecipeBox = await Hive.openBox<Recipe>(userRecipesBoxName);
    favoriteBox = await Hive.openBox(favoriteBoxName);
    ingredientsBox = await Hive.openBox(ingredientsBoxName);

    //Les recettes intégrées sont ajoutées une seule fois
    if (builtInRecipeBox.isEmpty) {
      final recipes = DummyData.getRecipes();
      for (var recipe in recipes) {
        await builtInRecipeBox.put(recipe.id, recipe);
      }
    }

    _isInitialized = true;
  }

  static void _ensureInitialized() {
    if (!_isInitialized) {
      throw Exception('HiveService non initialisé');
    }
  }

  /// email de l’utilisateur connecté
  static String? _currentUserId() {
    final userBox = Hive.box('userBox');
    return userBox.get('currentUser'); // email
  }

  // ================= RECETTES =================

  static List<Recipe> getAllRecipes() {
    _ensureInitialized();
    final builtIn = builtInRecipeBox.values.toList();
    final user = userRecipeBox.values.toList();
    return [...builtIn, ...user];
  }

  static List<Recipe> getUserRecipes() {
    _ensureInitialized();
    final userId = _currentUserId();
    if (userId == null) return [];
    return userRecipeBox.values.where((r) => r.userId == userId).toList();
  }

  static Future<void> addUserRecipe(Recipe recipe) async {
    _ensureInitialized();
    final userId = _currentUserId();
    if (userId == null) return;

    final recipeWithUser = recipe.copyWith(userId: userId);
    await userRecipeBox.put(recipeWithUser.id, recipeWithUser);
  }

  static Future<void> deleteUserRecipe(String recipeId) async {
    _ensureInitialized();
    await userRecipeBox.delete(recipeId);
  }

  static Future<void> updateUserRecipe(Recipe recipe) async {
    _ensureInitialized();
    await userRecipeBox.put(recipe.id, recipe);
  }

  static Recipe? getRecipeById(String recipeId) {
    _ensureInitialized();
    if (builtInRecipeBox.containsKey(recipeId)) {
      return builtInRecipeBox.get(recipeId);
    }
    if (userRecipeBox.containsKey(recipeId)) {
      return userRecipeBox.get(recipeId);
    }
    return null;
  }

  // ================= FAVORIS =================

  static String _favKey(String userId, String recipeId) =>
      '${userId}_$recipeId';

  static Future<void> toggleFavorite(String recipeId) async {
    _ensureInitialized();
    final userId = _currentUserId();
    if (userId == null) return;

    final key = _favKey(userId, recipeId);

    if (favoriteBox.containsKey(key)) {
      await favoriteBox.delete(key);
    } else {
      await favoriteBox.put(key, recipeId);
    }
  }

  static bool isFavorite(String recipeId) {
    _ensureInitialized();
    final userId = _currentUserId();
    if (userId == null) return false;

    final key = _favKey(userId, recipeId);
    return favoriteBox.containsKey(key);
  }

  static List<String> getFavoriteIds() {
    _ensureInitialized();
    final userId = _currentUserId();
    if (userId == null) return [];

    final keys = favoriteBox.keys.cast<String>();
    final forUser =
        keys.where((k) => k.startsWith('${userId}_')).toList();

    return forUser
        .map((k) => favoriteBox.get(k) as String)
        .toList();
  }

  static List<Recipe> getFavoriteRecipes() {
    final favIds = getFavoriteIds();
    final all = getAllRecipes();
    return all.where((r) => favIds.contains(r.id)).toList();
  }

  // ================= INGRÉDIENTS =================

  static Future<void> addIngredient(String ingredient) async {
    _ensureInitialized();
    final key = ingredient.toLowerCase().trim();
    if (key.isEmpty) return;
    if (!ingredientsBox.containsKey(key)) {
      await ingredientsBox.put(key, ingredient);
    }
  }

  static Future<void> removeIngredient(String ingredient) async {
    _ensureInitialized();
    final key = ingredient.toLowerCase().trim();
    await ingredientsBox.delete(key);
  }

  static List<String> getAvailableIngredients() {
    _ensureInitialized();
    return ingredientsBox.values.cast<String>().toList();
  }

  static Future<void> clearIngredients() async {
    _ensureInitialized();
    await ingredientsBox.clear();
  }

  static bool hasIngredient(String ingredient) {
    _ensureInitialized();
    final key = ingredient.toLowerCase().trim();
    return ingredientsBox.containsKey(key);
  }

  // ================= UTILISATEUR : effacer ses données =================

  static Future<void> clearAllUserData() async {
    _ensureInitialized();
    final userId = _currentUserId();
    if (userId == null) return;

    // Recettes de cet utilisateur
    final toDelete = userRecipeBox.values
        .where((r) => r.userId == userId)
        .map((r) => r.id)
        .toList();
    await userRecipeBox.deleteAll(toDelete);

    // Favoris de cet utilisateur
    final favKeys = favoriteBox.keys
        .where((k) => k.toString().startsWith('${userId}_'))
        .toList();
    await favoriteBox.deleteAll(favKeys);

    // Ingrédients (frigo perso)
    await ingredientsBox.clear();
  }

  static Future<void> close() async {
    if (_isInitialized) {
      await builtInRecipeBox.close();
      await userRecipeBox.close();
      await favoriteBox.close();
      await ingredientsBox.close();
      _isInitialized = false;
    }
  }
}
