import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';

class EditPhotoSection extends StatelessWidget {
  final bool isDark;
  final File? imageFile;
  final String? imagePath;
  final void Function(File file, String path) onPicked;

  const EditPhotoSection({
    super.key,
    required this.isDark,
    required this.imageFile,
    required this.imagePath,
    required this.onPicked,
  });

  Future<void> _pick(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: source,
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 85,
    );
    if (picked != null) onPicked(File(picked.path), picked.path);
  }

  void _show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF2A2A2A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xFF6B4EFF)),
                title: Text(
                  'Prendre une photo',
                  style: GoogleFonts.poppins(color: isDark ? Colors.white : Colors.black),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pick(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Color(0xFF6B4EFF)),
                title: Text(
                  'Choisir dans la galerie',
                  style: GoogleFonts.poppins(color: isDark ? Colors.white : Colors.black),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pick(ImageSource.gallery);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  DecorationImage? _decorationImage() {
    if (imageFile != null) {
      return DecorationImage(image: FileImage(imageFile!), fit: BoxFit.cover);
    }
    if (imagePath != null && imagePath!.startsWith('/')) {
      return DecorationImage(image: FileImage(File(imagePath!)), fit: BoxFit.cover);
    }
    if (imagePath != null && imagePath!.isNotEmpty) {
      return DecorationImage(image: AssetImage(imagePath!), fit: BoxFit.cover);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final hasNoImage = imageFile == null && (imagePath == null || imagePath!.isEmpty);

    return Center(
      child: GestureDetector(
        onTap: () => _show(context),
        child: Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
              width: 2,
            ),
            image: _decorationImage(),
          ),
          child: hasNoImage
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo, size: 48, color: isDark ? Colors.grey[400] : Colors.grey),
                    const SizedBox(height: 8),
                    Text(
                      'Changer la photo',
                      style: GoogleFonts.poppins(color: isDark ? Colors.grey[400] : Colors.grey),
                    ),
                  ],
                )
              : null,
        ),
      ),
    );
  }
}
