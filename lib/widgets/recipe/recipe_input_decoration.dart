import 'package:flutter/material.dart';

InputDecoration recipeInputDecoration(String hint, bool isDark) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: isDark ? const Color(0xFF1E1E1E) : const Color(0xFFF6F6F6),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
  );
}
