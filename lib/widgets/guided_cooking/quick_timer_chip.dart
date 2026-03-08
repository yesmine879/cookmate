import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuickTimerChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const QuickTimerChip({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF6B4EFF).withOpacity(isDark ? 0.2 : 0.1),
          border: Border.all(
            color: const Color(0xFF6B4EFF).withOpacity(0.4),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          '$label min',
          style: GoogleFonts.poppins(
            color: const Color(0xFF6B4EFF),
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
