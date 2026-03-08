import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GuidedTimerRunningCard extends StatelessWidget {
  final bool isDark;
  final int timerSeconds;
  final VoidCallback onStop;

  const GuidedTimerRunningCard({
    super.key,
    required this.isDark,
    required this.timerSeconds,
    required this.onStop,
  });

  String _format(int seconds) {
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF6B4EFF).withOpacity(isDark ? 0.2 : 0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.timer, color: Color(0xFF6B4EFF), size: 20),
              const SizedBox(width: 8),
              Text(
                'Minuteur en cours',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: const Color(0xFF6B4EFF),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _format(timerSeconds),
            style: GoogleFonts.poppins(
              fontSize: 56,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF6B4EFF),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onStop,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              'Arrêter le minuteur',
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
