import 'package:flutter/material.dart';
import 'recipe_input_decoration.dart';

class RecipeTextField extends StatelessWidget {
  final TextEditingController controller;
  final bool isDark;
  final String hint;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const RecipeTextField({
    super.key,
    required this.controller,
    required this.isDark,
    required this.hint,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: recipeInputDecoration(hint, isDark),
      validator: validator,
    );
  }
}
