import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'recipe_input_decoration.dart';
import 'section_title.dart';

class IngredientsSection extends StatelessWidget {
  final bool isDark;
  final List<String> items;
  final TextEditingController controller;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;

  const IngredientsSection({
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
        const SectionTitle('Ingrédients'),
        const SizedBox(height: 10),

        ...items.asMap().entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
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

        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: recipeInputDecoration('Ex : 200g de pâtes', isDark),
                onSubmitted: (_) => onAdd(),
              ),
            ),
            const SizedBox(width: 10),
            FloatingActionButton(
              mini: true,
              backgroundColor: const Color(0xFF6B4EFF),
              onPressed: onAdd,
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ],
        ),
      ],
    );
  }
}
