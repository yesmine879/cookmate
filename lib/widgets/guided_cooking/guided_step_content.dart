import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'guided_timer_running_card.dart';
import 'custom_timer_input.dart';

class GuidedStepContent extends StatelessWidget {
  final bool isDark;
  final String stepText;

  final bool isTimerRunning;
  final int timerSeconds;
  final VoidCallback onStopTimer;
  final void Function(int minutes) onStartTimer;

  const GuidedStepContent({
    super.key,
    required this.isDark,
    required this.stepText,
    required this.isTimerRunning,
    required this.timerSeconds,
    required this.onStopTimer,
    required this.onStartTimer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFF8F5F2),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Text(
              stepText,
              style: GoogleFonts.poppins(
                fontSize: 20,
                height: 1.6,
                color: isDark ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            if (isTimerRunning) ...[
              GuidedTimerRunningCard(
                isDark: isDark,
                timerSeconds: timerSeconds,
                onStop: onStopTimer,
              ),
              const SizedBox(height: 24),
            ] else ...[
              Text(
                "Besoin d'un minuteur pour cette étape ?",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              CustomTimerInput(onStartTimer: onStartTimer),
              const SizedBox(height: 24),
            ],
          ],
        ),
      ),
    );
  }
}
