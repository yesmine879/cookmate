import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'recipe_input_decoration.dart';
import 'section_title.dart';

class StepsSection extends StatelessWidget {
  final bool isDark;
  final List<String> items;
  final TextEditingController controller;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;

  const StepsSection({
    super.key,
    required this.isDark,
    required this.items,
    required this.controller,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Étapes de préparation'),
        const SizedBox(height: 10),

        ...items.asMap().entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        e.value,
                        style: GoogleFonts.poppins(
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: isDark ? Colors.grey[400] : Colors.black54),
                      onPressed: () => onRemove(e.key),
                    ),
                  ],
                ),
              ),
            )),

        TextField(
          controller: controller,
          maxLines: 3,
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
          decoration: recipeInputDecoration("Décrivez l'étape...", isDark),
        ),
        const SizedBox(height: 10),

        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onAdd,
            icon: Icon(Icons.add, color: isDark ? const Color(0xFF6B4EFF) : null),
            label: Text(
              'Ajouter une étape',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: isDark ? const Color(0xFF6B4EFF) : null,
              ),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              side: BorderSide(color: isDark ? const Color(0xFF6B4EFF) : Colors.grey),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ],
    );
  }
}
