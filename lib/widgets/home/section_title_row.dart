import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SectionTitleRow extends StatelessWidget {
  final String title;
  final String actionText;
  final VoidCallback onAction;

  const SectionTitleRow({
    super.key,
    required this.title,
    required this.actionText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          TextButton(
            onPressed: onAction,
            child: Text(
              actionText,
              style: GoogleFonts.poppins(
                color: const Color(0xFF6B4EFF),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
