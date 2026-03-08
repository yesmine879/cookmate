//Partie generer avec IA 
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // COULEURS PRINCIPALES (Mode Clair)
  static final Color primary = Color(0xFF6B4EFF);     // violet moderne
  static final Color background = Color(0xFFF8F5F2);  // beige très clair
  static final Color surface = Colors.white;
  static final Color textDark = Color(0xFF2D2D2D);
  static final Color textLight = Color(0xFF7D7D7D);
  
  // ✨ COULEURS DARK MODE AMÉLIORÉES - Plus douces et élégantes
  static final Color darkBackground = Color(0xFF121212);    // Noir doux (pas trop profond)
  static final Color darkSurface = Color(0xFF1E1E1E);       // Surface principale plus claire
  static final Color darkCard = Color(0xFF2C2C2C);          // Cartes avec meilleur contraste
  static final Color darkCardElevated = Color(0xFF333333);  // Cartes "élevées" (hover, focus)
  static final Color darkTextPrimary = Color(0xFFEEEEEE);   // Texte principal plus lumineux
  static final Color darkTextSecondary = Color(0xFFB8B8B8); // Texte secondaire plus visible
  static final Color darkDivider = Color(0xFF404040);       // Dividers plus subtils
  
  // Violet adapté au mode sombre (légèrement plus clair pour meilleur contraste)
  static final Color primaryDark = Color(0xFF8A6FFF);

  // ✅ THÈME CLAIR (Inchangé)
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primary,
    scaffoldBackgroundColor: background,
    fontFamily: GoogleFonts.poppins().fontFamily,
    
    colorScheme: ColorScheme.light(
      primary: primary,
      secondary: primary,
      surface: surface,
      background: background,
      onPrimary: Colors.white,
      onSurface: textDark,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textDark,
      ),
      iconTheme: IconThemeData(color: textDark),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: textLight,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.symmetric(vertical: 16),
        elevation: 0,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: primary, width: 2),
      ),
      hintStyle: GoogleFonts.poppins(color: textLight),
    ),
    
    cardColor: surface,
    cardTheme: CardThemeData(
      color: surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    
    textTheme: TextTheme(
      displayLarge: GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: textDark,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: textDark,
      ),
      bodyLarge: GoogleFonts.poppins(fontSize: 16, color: textDark),
      bodyMedium: GoogleFonts.poppins(fontSize: 14, color: textDark),
    ),
  );

  // ✨ THÈME SOMBRE AMÉLIORÉ - Élégant, Moderne, Contrasté
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: primaryDark,
    scaffoldBackgroundColor: darkBackground,
    fontFamily: GoogleFonts.poppins().fontFamily,
    
    colorScheme: ColorScheme.dark(
      primary: primaryDark,
      secondary: primaryDark,
      surface: darkSurface,
      background: darkBackground,
      onPrimary: Colors.white,
      onSurface: darkTextPrimary,
      onBackground: darkTextPrimary,
      surfaceVariant: darkCard, // Pour les cartes et éléments secondaires
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: darkTextPrimary,
      ),
      iconTheme: IconThemeData(color: darkTextPrimary),
    ),

    // ✨ Bottom Nav Bar plus élégante
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: darkCard,
      selectedItemColor: primaryDark,
      unselectedItemColor: darkTextSecondary,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: GoogleFonts.poppins(
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
    ),

    // ✨ Boutons plus vibrants en mode sombre
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryDark,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        elevation: 0,
        shadowColor: primaryDark.withOpacity(0.3),
      ),
    ),

    // ✨ Inputs mieux contrastés
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkCard,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: darkDivider, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: darkDivider, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: primaryDark, width: 2),
      ),
      hintStyle: GoogleFonts.poppins(color: darkTextSecondary),
    ),
    
    // ✨ Cartes avec meilleur contraste
    cardColor: darkCard,
    cardTheme: CardThemeData(
      color: darkCard,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: darkDivider.withOpacity(0.3), width: 1),
      ),
    ),
    
    // ✨ Textes plus lisibles
    textTheme: TextTheme(
      displayLarge: GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: darkTextPrimary,
        letterSpacing: -0.5,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: darkTextPrimary,
        letterSpacing: -0.3,
      ),
      bodyLarge: GoogleFonts.poppins(
        fontSize: 16,
        color: darkTextPrimary,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14,
        color: darkTextSecondary,
        height: 1.5,
      ),
    ),
    
    // ✨ Dividers et bordures plus subtiles
    dividerColor: darkDivider,
    dividerTheme: DividerThemeData(
      color: darkDivider,
      thickness: 1,
      space: 1,
    ),
    
    // ✨ Icônes plus visibles
    iconTheme: IconThemeData(color: darkTextPrimary, size: 24),
    
    // ✨ Dialog plus élégants
    dialogTheme: DialogThemeData(
      backgroundColor: darkCard,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: darkTextPrimary,
      ),
      contentTextStyle: GoogleFonts.poppins(
        fontSize: 14,
        color: darkTextSecondary,
        height: 1.5,
      ),
    ),
    
    // ✨ SnackBar moderne
    snackBarTheme: SnackBarThemeData(
      backgroundColor: darkCardElevated,
      contentTextStyle: GoogleFonts.poppins(color: darkTextPrimary),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      behavior: SnackBarBehavior.floating,
      elevation: 4,
    ),
  );
}