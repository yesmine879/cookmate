import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditSectionTitle extends StatelessWidget {
  final String text;
  const EditSectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: isDark ? Colors.white : Colors.black,
      ),
    );
  }
}
