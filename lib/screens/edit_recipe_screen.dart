import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../data/models/recipe.dart';
import '../data/hive_service.dart';

class EditRecipeScreen extends StatefulWidget {
  final Recipe recipe;

  const EditRecipeScreen({super.key, required this.recipe});

  @override
  State<EditRecipeScreen> createState() => _EditRecipeScreenState();
}

class _EditRecipeScreenState extends State<EditRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _prepTimeController;
  final _ingredientController = TextEditingController();
  final _stepController = TextEditingController();

  File? _imageFile;
  String? _imagePath;
  late List<String> _ingredients;
  late List<String> _steps;
  late String _selectedDifficulty;
  late String _selectedCategory;
  late List<String> _selectedTags;

  final List<String> _difficulties = ['Facile', 'Moyen', 'Difficile'];
  final List<String> _categories = [
    'Petit-déjeuner',
    'Déjeuner',
    'Dîner',
    'Dessert'
  ];
  final List<String> _availableTags = [
    'Rapide',
    'Santé',
    'Végétarien',
    'Végétalien',
    'Épicé',
    'Sucré',
    'Réconfortant',
  ];

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.recipe.title);
    _prepTimeController =
        TextEditingController(text: widget.recipe.prepTime.toString());
    _imagePath = widget.recipe.imagePath;
    _ingredients = List.from(widget.recipe.ingredients);
    _steps = List.from(widget.recipe.steps);
    _selectedDifficulty = widget.recipe.difficulty;
    _selectedCategory = widget.recipe.category;
    _selectedTags = List.from(widget.recipe.tags);
  }

  Future<void> _pickImageFromCamera() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        _imagePath = pickedFile.path;
      });
    }
  }

  Future<void> _pickImageFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
        _imagePath = pickedFile.path;
      });
    }
  }

  void _showImageSourceDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xFF6B4EFF)),
                title: Text(
                  'Prendre une photo',
                  style: GoogleFonts.poppins(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromCamera();
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.photo_library, color: Color(0xFF6B4EFF)),
                title: Text(
                  'Choisir dans la galerie',
                  style: GoogleFonts.poppins(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromGallery();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addIngredient() {
    if (_ingredientController.text.trim().isEmpty) return;
    setState(() {
      _ingredients.add(_ingredientController.text.trim());
      _ingredientController.clear();
    });
  }

  void _addStep() {
    if (_stepController.text.trim().isEmpty) return;
    setState(() {
      _steps.add(_stepController.text.trim());
      _stepController.clear();
    });
  }

  Future<void> _saveRecipe() async {
    if (!_formKey.currentState!.validate()) return;
    if (_ingredients.isEmpty) {
      _showError('Ajoutez au moins un ingrédient');
      return;
    }
    if (_steps.isEmpty) {
      _showError('Ajoutez au moins une étape');
      return;
    }

    setState(() => _isLoading = true);

    try {
      final updatedRecipe = Recipe(
        id: widget.recipe.id,
        title: _titleController.text.trim(),
        imagePath: _imagePath ?? 'assets/images/default_recipe.png',
        ingredients: _ingredients,
        steps: _steps,
        prepTime: int.parse(_prepTimeController.text),
        difficulty: _selectedDifficulty,
        category: _selectedCategory,
        tags: _selectedTags,
        isFavorite: widget.recipe.isFavorite, 
        userId: widget.recipe.userId,          
      );

      await HiveService.updateUserRecipe(updatedRecipe);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('✅ Recette mise à jour !'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );

        Navigator.pop(context);
      }
    } catch (e) {
      _showError('Erreur lors de la mise à jour : $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F5F2),
      appBar: AppBar(
        title: Text(
          'Modifier la Recette',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: isDark ? Colors.white : Colors.black,
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PHOTO
              Center(
                child: GestureDetector(
                  onTap: _showImageSourceDialog,
                  child: Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isDark
                            ? Colors.grey.shade700
                            : Colors.grey.shade300,
                        width: 2,
                      ),
                      image: _imageFile != null
                          ? DecorationImage(
                              image: FileImage(_imageFile!), fit: BoxFit.cover)
                          : (_imagePath != null &&
                                  _imagePath!.startsWith('/'))
                              ? DecorationImage(
                                  image: FileImage(File(_imagePath!)),
                                  fit: BoxFit.cover,
                                )
                              : (_imagePath != null && _imagePath!.isNotEmpty)
                                  ? DecorationImage(
                                      image: AssetImage(_imagePath!),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                    ),
                    child: (_imageFile == null &&
                            (_imagePath == null || _imagePath!.isEmpty))
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_a_photo,
                                size: 48,
                                color:
                                    isDark ? Colors.grey[400] : Colors.grey,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Changer la photo',
                                style: GoogleFonts.poppins(
                                  color:
                                      isDark ? Colors.grey[400] : Colors.grey,
                                ),
                              ),
                            ],
                          )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // TITRE
              _buildSectionTitle('Titre de la recette', isDark),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black),
                decoration:
                    _inputDecoration('Ex : Pâtes Carbonara', isDark),
                validator: (v) => v!.isEmpty ? 'Titre requis' : null,
              ),

              const SizedBox(height: 24),

              // TEMPS
              _buildSectionTitle('Temps de préparation (minutes)', isDark),
              const SizedBox(height: 12),
              TextFormField(
                controller: _prepTimeController,
                keyboardType: TextInputType.number,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black),
                decoration: _inputDecoration('Ex : 30', isDark),
                validator: (v) {
                  if (v!.isEmpty) return 'Temps requis';
                  if (int.tryParse(v) == null) return 'Nombre invalide';
                  return null;
                },
              ),

              const SizedBox(height: 24),

              // DIFFICULTÉ
              _buildSectionTitle('Difficulté', isDark),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: _difficulties.map((diff) {
                  final isSelected = _selectedDifficulty == diff;
                  return ChoiceChip(
                    label: Text(diff),
                    selected: isSelected,
                    onSelected: (selected) =>
                        setState(() => _selectedDifficulty = diff),
                    selectedColor: const Color(0xFF6B4EFF),
                    backgroundColor:
                        isDark ? const Color(0xFF2A2A2A) : null,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.white70 : Colors.black87),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // CATÉGORIE
              _buildSectionTitle('Catégorie', isDark),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: _categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (selected) =>
                        setState(() => _selectedCategory = cat),
                    selectedColor: const Color(0xFF6B4EFF),
                    backgroundColor:
                        isDark ? const Color(0xFF2A2A2A) : null,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.white70 : Colors.black87),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // TAGS
              _buildSectionTitle('Étiquettes (optionnel)', isDark),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _availableTags.map((tag) {
                  final isSelected = _selectedTags.contains(tag);
                  return FilterChip(
                    label: Text(tag),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedTags.add(tag);
                        } else {
                          _selectedTags.remove(tag);
                        }
                      });
                    },
                    selectedColor:
                        const Color(0xFF6B4EFF).withOpacity(0.2),
                    backgroundColor:
                        isDark ? const Color(0xFF2A2A2A) : null,
                    checkmarkColor: const Color(0xFF6B4EFF),
                    labelStyle: TextStyle(
                      color:
                          isDark ? Colors.white70 : Colors.black87,
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),

              // INGRÉDIENTS
              _buildSectionTitle('Ingrédients', isDark),
              const SizedBox(height: 12),
              if (_ingredients.isNotEmpty) ...[
                ..._ingredients.asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF2A2A2A)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: const Color(0xFF6B4EFF),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${entry.key + 1}',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: GoogleFonts.poppins(
                                color: isDark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.close,
                              size: 20,
                              color: isDark
                                  ? Colors.grey[400]
                                  : Colors.black54,
                            ),
                            onPressed: () => setState(
                                () => _ingredients.removeAt(entry.key)),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ingredientController,
                      style: TextStyle(
                          color:
                              isDark ? Colors.white : Colors.black),
                      decoration: _inputDecoration(
                          'Ex : 200g de pâtes', isDark),
                      onSubmitted: (_) => _addIngredient(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FloatingActionButton(
                    mini: true,
                    backgroundColor: const Color(0xFF6B4EFF),
                    onPressed: _addIngredient,
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // ÉTAPES
              _buildSectionTitle('Étapes de préparation', isDark),
              const SizedBox(height: 12),
              if (_steps.isNotEmpty) ...[
                ..._steps.asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF2A2A2A)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: const Color(0xFF6B4EFF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${entry.key + 1}',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              entry.value,
                              style: GoogleFonts.poppins(
                                color: isDark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.close,
                              size: 20,
                              color: isDark
                                  ? Colors.grey[400]
                                  : Colors.black54,
                            ),
                            onPressed: () => setState(
                                () => _steps.removeAt(entry.key)),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _stepController,
                maxLines: 3,
                style: TextStyle(
                    color: isDark ? Colors.white : Colors.black),
                decoration: _inputDecoration(
                    'Décrivez l\'étape...', isDark),
                onSubmitted: (_) => _addStep(),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _addStep,
                  icon: Icon(
                    Icons.add,
                    color: isDark ? const Color(0xFF6B4EFF) : null,
                  ),
                  label: Text(
                    'Ajouter une étape',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: isDark ? const Color(0xFF6B4EFF) : null,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                      color: isDark
                          ? const Color(0xFF6B4EFF)
                          : Colors.grey,
                    ),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // BOUTON ENREGISTRER
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveRecipe,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B4EFF),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          'Enregistrer les modifications',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: isDark ? Colors.white : Colors.black,
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, bool isDark) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: isDark ? Colors.grey[600] : Colors.grey[400],
      ),
      filled: true,
      fillColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _ingredientController.dispose();
    _stepController.dispose();
    _prepTimeController.dispose();
    super.dispose();
  }
}
