import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import '../data/hive_service.dart';
import '../data/models/recipe.dart';
import 'settings_screen.dart';
import 'recipe_detail_screen.dart';
import 'edit_recipe_screen.dart';
import 'package:share_plus/share_plus.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();
  String? _profileImagePath;
  List<Recipe> _userRecipes = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _loadProfileImage();
    _loadUserRecipes();
  }

  void _loadProfileImage() {
    final userBox = Hive.box('userBox');
    final currentUser = userBox.get('currentUser', defaultValue: 'user');
    setState(() {
      _profileImagePath = userBox.get('profileImagePath_$currentUser');
    });
  }

  void _loadUserRecipes() {
    setState(() {
      _userRecipes = HiveService.getUserRecipes();
    });
  }

  void _shareRecipe(Recipe recipe) async {
    final text = '''
🍽️ ${recipe.title}

⏱️ Temps: ${recipe.prepTime} min
📊 Difficulté: ${recipe.difficulty}
🏷️ Catégorie: ${recipe.category}

📝 Ingrédients:
${recipe.ingredients.map((i) => '• $i').join('\n')}

👨‍🍳 Préparation:
${recipe.steps.asMap().entries.map((e) => '${e.key + 1}. ${e.value}').join('\n\n')}

Partagé via CookMate 🍳
''';

    try {
      if (recipe.imagePath.startsWith('/')) {
        await Share.shareXFiles(
          [XFile(recipe.imagePath)],
          text: text,
        );
      } else {
        await Share.share(text);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors du partage', style: GoogleFonts.poppins()),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _showImageSourceDialog() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Photo de profil',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Color(0xFF6B4EFF)),
              title: Text(
                'Prendre une photo',
                style: GoogleFonts.poppins(
                    color: isDark ? Colors.white : Colors.black),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.photo_library, color: Color(0xFF6B4EFF)),
              title: Text(
                'Choisir de la galerie',
                style: GoogleFonts.poppins(
                    color: isDark ? Colors.white : Colors.black),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
            if (_profileImagePath != null)
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: Text(
                  'Supprimer la photo',
                  style: GoogleFonts.poppins(
                      color: isDark ? Colors.white : Colors.black),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _removeProfileImage();
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 70,
        maxWidth: 800,
      );
      if (image != null) {
        final userBox = Hive.box('userBox');
        final currentUser = userBox.get('currentUser', defaultValue: 'user');
        await userBox.put('profileImagePath_$currentUser', image.path);
        setState(() => _profileImagePath = image.path);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Photo de profil mise à jour !',
                style: GoogleFonts.poppins()),
            backgroundColor: const Color(0xFF6B4EFF),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur lors de la sélection',
              style: GoogleFonts.poppins()),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _removeProfileImage() async {
    final userBox = Hive.box('userBox');
    final currentUser = userBox.get('currentUser', defaultValue: 'user');
    await userBox.delete('profileImagePath_$currentUser');
    setState(() => _profileImagePath = null);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('Photo supprimée', style: GoogleFonts.poppins()),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showRecipeOptions(Recipe recipe) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.edit, color: Color(0xFF6B4EFF)),
                title: Text(
                  'Modifier',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => EditRecipeScreen(recipe: recipe)),
                  ).then((_) => _loadUserRecipes());
                },
              ),
              ListTile(
                leading: const Icon(Icons.share, color: Colors.blue),
                title: Text(
                  'Partager',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _shareRecipe(recipe);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: Text(
                  'Supprimer',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _confirmDelete(recipe);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmDelete(Recipe recipe) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Supprimer la recette ?',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        content: Text(
          'Voulez-vous vraiment supprimer "${recipe.title}" ?\n\nCette action est irréversible.',
          style: GoogleFonts.poppins(
              color: isDark ? Colors.white70 : Colors.black87),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Annuler',
              style: GoogleFonts.poppins(
                color: isDark ? Colors.grey[400] : Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              await HiveService.deleteUserRecipe(recipe.id);
              Navigator.pop(context);
              _loadUserRecipes();
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content:
                      Text('Recette supprimée', style: GoogleFonts.poppins()),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('Supprimer',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final userBox = Hive.box('userBox');
    final currentUser = userBox.get('currentUser', defaultValue: 'Utilisateur');

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F5F2),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor:
                isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F5F2),
            elevation: 0,
            pinned: true,
            title: Text(
              currentUser.split('@')[0],
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            centerTitle: false,
            actions: [
              IconButton(
                icon: Icon(
                  Icons.settings,
                  color: isDark ? Colors.white : Colors.black87,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SettingsScreen()),
                  );
                },
              ),
            ],
          ),

          // Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: _showImageSourceDialog,
                        child: Stack(
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: _profileImagePath == null
                                    ? const LinearGradient(
                                        colors: [
                                          Color(0xFF6B4EFF),
                                          Color(0xFF8B7EFF)
                                        ],
                                      )
                                    : null,
                                image: _profileImagePath != null
                                    ? DecorationImage(
                                        image:
                                            FileImage(File(_profileImagePath!)),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                                border: Border.all(
                                  color: isDark
                                      ? const Color(0xFF2A2A2A)
                                      : Colors.white,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF6B4EFF)
                                        .withOpacity(0.3),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: _profileImagePath == null
                                  ? const Icon(Icons.person,
                                      size: 45, color: Colors.white)
                                  : null,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? const Color(0xFF2A2A2A)
                                      : Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.camera_alt,
                                    size: 16, color: Color(0xFF6B4EFF)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatColumn(
                                _userRecipes.length.toString(),
                                'Recettes',
                                isDark),
                            _buildStatColumn(
                                HiveService.getFavoriteIds().length.toString(),
                                'Favoris',
                                isDark),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentUser.split('@')[0],
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentUser,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color:
                                isDark ? Colors.grey[400] : Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '🍳 Passionné de cuisine',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color:
                                isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Divider(
                      color: isDark ? Colors.grey[800] : Colors.grey[300]),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.grid_on, color: Color(0xFF6B4EFF)),
                      const SizedBox(width: 8),
                      Text(
                        'Mes recettes',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${_userRecipes.length}',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF6B4EFF),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Grille
          _userRecipes.isEmpty
              ? SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.restaurant_menu,
                          size: 80,
                          color: isDark
                              ? Colors.grey[700]
                              : Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Aucune recette pour le moment',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: isDark
                                ? Colors.grey[500]
                                : Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Appuyez sur + pour créer votre première recette !',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: isDark
                                ? Colors.grey[600]
                                : Colors.grey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 2,
                      mainAxisSpacing: 2,
                      childAspectRatio: 1,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final recipe = _userRecipes[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    RecipeDetailScreen(recipe: recipe),
                              ),
                            );
                          },
                          onLongPress: () => _showRecipeOptions(recipe),
                          child:
                              _buildRecipeGridItem(recipe, isDark),
                        );
                      },
                      childCount: _userRecipes.length,
                    ),
                  ),
                ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildStatColumn(
      String number, String label, bool isDark) {
    return Column(
      children: [
        Text(
          number,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: isDark ? Colors.grey[400] : Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget _buildRecipeGridItem(Recipe recipe, bool isDark) {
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
          if (recipe.imagePath.startsWith('/'))
            Image.file(
              File(recipe.imagePath),
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  _buildDefaultRecipeImage(isDark),
            )
          else
            Image.asset(
              recipe.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  _buildDefaultRecipeImage(isDark),
            ),
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.more_vert,
                  color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultRecipeImage(bool isDark) {
    return Container(
      color: const Color(0xFF6B4EFF)
          .withOpacity(isDark ? 0.2 : 0.1),
      child: const Center(
        child: Icon(Icons.restaurant,
            size: 40, color: Color(0xFF6B4EFF)),
      ),
    );
  }
}
