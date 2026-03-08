import 'package:flutter/material.dart';
import 'edit_input_decoration.dart';
import 'edit_section_title.dart';

class EditTitleTimeSection extends StatelessWidget {
  final bool isDark;
  final TextEditingController titleController;
  final TextEditingController prepTimeController;

  const EditTitleTimeSection({
    super.key,
    required this.isDark,
    required this.titleController,
    required this.prepTimeController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const EditSectionTitle('Titre de la recette'),
        const SizedBox(height: 10),
        TextFormField(
          controller: titleController,
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
          decoration: editInputDecoration('Ex : Pâtes Carbonara', isDark),
          validator: (v) => (v == null || v.isEmpty) ? 'Titre requis' : null,
        ),
        const SizedBox(height: 20),
        const EditSectionTitle('Temps de préparation (minutes)'),
        const SizedBox(height: 10),
        TextFormField(
          controller: prepTimeController,
          keyboardType: TextInputType.number,
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
          decoration: editInputDecoration('Ex : 30', isDark),
          validator: (v) {
            if (v == null || v.isEmpty) return 'Temps requis';
            if (int.tryParse(v) == null) return 'Nombre invalide';
            return null;
          },
        ),
      ],
    );
  }
}
