import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoritesHeader extends StatelessWidget {
  final int count;
  const FavoritesHeader({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF6B4EFF).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.favorite, color: Color(0xFF6B4EFF), size: 20),
                const SizedBox(width: 8),
                Text(
                  '$count recette${count > 1 ? 's' : ''}',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6B4EFF),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
