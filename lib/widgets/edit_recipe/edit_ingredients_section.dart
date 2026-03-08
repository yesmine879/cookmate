import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'edit_input_decoration.dart';
import 'edit_section_title.dart';

class EditIngredientsSection extends StatelessWidget {
  final bool isDark;
  final List<String> items;
  final TextEditingController controller;
  final VoidCallback onAdd;
  final void Function(int index) onRemove;

  const EditIngredientsSection({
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
        const EditSectionTitle('Ingrédients'),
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
                Container(
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6B4EFF),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${e.key + 1}',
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
                    e.value,
                    style: GoogleFonts.poppins(
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, size: 20, color: isDark ? Colors.grey[400] : Colors.black54),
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
                decoration: editInputDecoration('Ex : 200g de pâtes', isDark),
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
