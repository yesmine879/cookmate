import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/hive_service.dart';
import '../data/models/recipe.dart';
import '../widgets/filter_bottom_sheet.dart';
import 'recipe_detail_screen.dart';

class IngredientFinderScreen extends StatefulWidget {
  const IngredientFinderScreen({super.key});
  
  @override
  State<IngredientFinderScreen> createState() => _IngredientFinderScreenState();
}

class _IngredientFinderScreenState extends State<IngredientFinderScreen> {
  final TextEditingController _ingredientController = TextEditingController();
  List<String> availableIngredients = [];
  List<Recipe> allRecipes = [];
  List<Recipe> filteredRecipes = [];
  Map<String, dynamic> appliedFilters = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    allRecipes = HiveService.getAllRecipes();
    availableIngredients = HiveService.getAvailableIngredients();
    _applyFiltersAndSearch();
    print('🥕 Ingredient Finder : ${allRecipes.length} recettes chargées');
  }

  void _addIngredient() {
    if (_ingredientController.text.isEmpty) return;
    final ingredient = _ingredientController.text.trim();
    HiveService.addIngredient(ingredient);

    setState(() {
      availableIngredients.add(ingredient);
      _ingredientController.clear();
      _applyFiltersAndSearch();
    });
  }

  void _removeIngredient(String ingredient) {
    HiveService.removeIngredient(ingredient);

    setState(() {
      availableIngredients.remove(ingredient);
      _applyFiltersAndSearch();
    });
  }

  bool _recipeMatchesIngredients(Recipe recipe) {
    if (availableIngredients.isEmpty) return true;

    for (String userIngredient in availableIngredients) {
      bool found = false;
      
      for (String recipeIngredient in recipe.ingredients) {
        if (recipeIngredient.toLowerCase().contains(userIngredient.toLowerCase())) {
          found = true;
          break;
        }
      }
      
      if (!found) return false;
    }
    
    return true;
  }

  void _applyFiltersAndSearch() {
    List<Recipe> result = allRecipes.where((recipe) {
      if (!_recipeMatchesIngredients(recipe)) return false;

      if (appliedFilters["category"] != null && 
          appliedFilters["category"].toString().isNotEmpty &&
          recipe.category != appliedFilters["category"]) {
        return false;
      }

      if (appliedFilters["difficulty"] != null && 
          appliedFilters["difficulty"].toString().isNotEmpty &&
          recipe.difficulty != appliedFilters["difficulty"]) {
        return false;
      }

      if (appliedFilters["maxTime"] != null && 
          appliedFilters["maxTime"] > 0 &&
          recipe.prepTime > appliedFilters["maxTime"]) {
        return false;
      }

      if (appliedFilters["tags"] != null && 
          (appliedFilters["tags"] as List).isNotEmpty) {
        final requiredTags = appliedFilters["tags"] as List<String>;
        if (!requiredTags.every((tag) => recipe.tags.contains(tag))) {
          return false;
        }
      }

      return true;
    }).toList();

    setState(() => filteredRecipes = result);
  }

  @override
  void dispose() {
    _ingredientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? const Color(0xFF8A6FFF) : const Color(0xFF6B4EFF);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Chercheur d'Ingrédients",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Theme.of(context).textTheme.displayMedium?.color,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.tune, color: primaryColor),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => FilterBottomSheet(
                      onApplyFilters: (filters) {
                        setState(() => appliedFilters = filters);
                        _applyFiltersAndSearch();
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Filtres appliqués !", style: GoogleFonts.poppins()),
                            duration: const Duration(seconds: 1),
                            backgroundColor: primaryColor,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
              if (_hasActiveFilters())
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      _countActiveFilters().toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      // ✅ CORRECTION : Ajout de SingleChildScrollView pour éviter l'overflow
      body: Column(
        children: [
          // ✅ Section ingrédients avec scroll
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "Mes ingrédients disponibles",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).textTheme.displayMedium?.color,
                          ),
                        ),
                      ),
                      if (availableIngredients.isNotEmpty)
                        TextButton(
                          onPressed: () {
                            setState(() {
                              for (var ing in List.from(availableIngredients)) {
                                HiveService.removeIngredient(ing);
                              }
                              availableIngredients.clear();
                              _applyFiltersAndSearch();
                            });
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            minimumSize: const Size(0, 36),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            "Tout effacer",
                            style: TextStyle(
                              color: Colors.red[700],
                              fontSize: 14,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Chips des ingrédients
                  if (availableIngredients.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: availableIngredients.map((ing) {
                        return Chip(
                          label: Text(
                            ing,
                            style: GoogleFonts.poppins(color: primaryColor),
                          ),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          onDeleted: () => _removeIngredient(ing),
                          backgroundColor: primaryColor.withOpacity(0.1),
                        );
                      }).toList(),
                    ),

                  const SizedBox(height: 16),

                  // Champ d'ajout d'ingrédient
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _ingredientController,
                          style: GoogleFonts.poppins(
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                          decoration: InputDecoration(
                            hintText: "Ex: Tomates, Poulet...",
                            hintStyle: GoogleFonts.poppins(
                              color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.5),
                            ),
                            filled: true,
                            fillColor: Theme.of(context).cardColor,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: Icon(
                              Icons.add,
                              color: Theme.of(context).iconTheme.color,
                            ),
                          ),
                          onSubmitted: (_) => _addIngredient(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      FloatingActionButton(
                        mini: true,
                        backgroundColor: primaryColor,
                        onPressed: _addIngredient,
                        child: const Icon(Icons.check, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Divider(height: 1, color: Theme.of(context).dividerColor),

          // Affichage du nombre de résultats
          if (availableIngredients.isNotEmpty || _hasActiveFilters())
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                "${filteredRecipes.length} recette${filteredRecipes.length > 1 ? 's' : ''} trouvée${filteredRecipes.length > 1 ? 's' : ''}",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: primaryColor,
                ),
              ),
            ),

          // Résultats
          Expanded(
            child: filteredRecipes.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.58,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: filteredRecipes.length,
                    itemBuilder: (context, index) {
                      final recipe = filteredRecipes[index];
                      final isFav = HiveService.isFavorite(recipe.id);

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => RecipeDetailScreen(recipe: recipe),
                            ),
                          ).then((_) {
                            setState(() {});
                          });
                        },
                        child: _buildRecipeCard(recipe, isFav),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  bool _hasActiveFilters() {
    if (appliedFilters["category"] != null && appliedFilters["category"].toString().isNotEmpty) return true;
    if (appliedFilters["difficulty"] != null && appliedFilters["difficulty"].toString().isNotEmpty) return true;
    if (appliedFilters["maxTime"] != null && appliedFilters["maxTime"] > 0) return true;
    if (appliedFilters["tags"] != null && (appliedFilters["tags"] as List).isNotEmpty) return true;
    return false;
  }

  int _countActiveFilters() {
    int count = 0;
    if (appliedFilters["category"] != null && appliedFilters["category"].toString().isNotEmpty) count++;
    if (appliedFilters["difficulty"] != null && appliedFilters["difficulty"].toString().isNotEmpty) count++;
    if (appliedFilters["maxTime"] != null && appliedFilters["maxTime"] > 0) count++;
    if (appliedFilters["tags"] != null && (appliedFilters["tags"] as List).isNotEmpty) count++;
    return count;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.kitchen,
            size: 80,
            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              availableIngredients.isEmpty && !_hasActiveFilters()
                  ? "Entrez vos ingrédients pour voir les recettes possibles"
                  : "Aucune recette ne correspond à vos critères",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
              ),
            ),
          ),
          if (_hasActiveFilters())
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: TextButton(
                onPressed: () {
                  setState(() {
                    appliedFilters.clear();
                    _applyFiltersAndSearch();
                  });
                },
                child: Text(
                  "Réinitialiser les filtres",
                  style: GoogleFonts.poppins(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF8A6FFF)
                        : const Color(0xFF6B4EFF),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildRecipeCard(Recipe recipe, bool isFav) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? const Color(0xFF8A6FFF) : const Color(0xFF6B4EFF);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? []
            : [
                const BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                )
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: _buildRecipeImage(recipe),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () {
                    HiveService.toggleFavorite(recipe.id);
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.grey,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
                    ),
                    Text(
                      " ${recipe.prepTime} min",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: recipe.tags.map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        tag,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeImage(Recipe recipe) {
    if (recipe.imagePath.isEmpty) {
      return Container(
        height: 120,
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey[800]
            : Colors.grey[300],
        child: Icon(
          Icons.restaurant,
          size: 50,
          color: Theme.of(context).iconTheme.color?.withOpacity(0.3),
        ),
      );
    }

    if (recipe.imagePath.startsWith('assets/')) {
      return Image.asset(
        recipe.imagePath,
        height: 120,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          height: 120,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[800]
              : Colors.grey[300],
          child: Icon(
            Icons.restaurant,
            size: 50,
            color: Theme.of(context).iconTheme.color?.withOpacity(0.3),
          ),
        ),
      );
    }

    return Image.file(
      File(recipe.imagePath),
      height: 120,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        height: 120,
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey[800]
            : Colors.grey[300],
        child: Icon(
          Icons.restaurant,
          size: 50,
          color: Theme.of(context).iconTheme.color?.withOpacity(0.3),
        ),
      ),
    );
  }
}