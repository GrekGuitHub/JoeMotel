import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Or métallique
  static const Color primary = Color(0xFFD4AF37); // Or doré
  static const Color primaryDark = Color(0xFFB8860B); // Or foncé
  static const Color primaryLight = Color(0xFFFFD700); // Or brillant
  
  // Secondary Colors - Or champagne
  static const Color secondary = Color(0xFFC9B037);
  static const Color secondaryDark = Color(0xFFA67C00);
  static const Color secondaryLight = Color(0xFFE6C547);
  
  // Accent Colors
  static const Color accent = Color.fromARGB(255, 217, 167, 1);
  static const Color accentRed = Color(0xFFB8860B);
  
  // Background Colors - Noir luxueux
  static const Color background = Color(0xFF000000); // Noir pur
  static const Color backgroundDark = Color(0xFF0A0A0A); // Noir très foncé
  static const Color surface = Color(0xFF1A1A1A); // Gris très foncé
  static const Color surfaceDark = Color(0xFF0F0F0F);
  
  // Text Colors - Or et blanc
  static const Color textPrimary = Color(0xFFFFFFFF); // Blanc
  static const Color textSecondary = Color(0xFFD4AF37); // Or
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textWhite = Color(0xFFFFFFFF);
  
  // Status Colors
  static const Color success = Color(0xFFD4AF37); // Or
  static const Color warning = Color(0xFFFFA500);
  static const Color error = Color(0xFFDC143C); // Rouge foncé
  static const Color info = Color(0xFFD4AF37);
  
  // Border & Divider - Or
  static const Color border = Color(0xFF333333);
  static const Color divider = Color(0xFF2A2A2A);
  
  // Shadow - Or doux
  static const Color shadow = Color(0x33D4AF37);
  static const Color shadowDark = Color(0x66000000);
  
  // Gradient - Noir vers Or
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF000000), Color(0xFF1A1A1A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFFFD700)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Booking Status Colors
  static const Color statusPending = Color(0xFFD4AF37);
  static const Color statusPartiallyPaid = Color(0xFFFFD700);
  static const Color statusFullyPaid = Color(0xFF228B22);
  static const Color statusCancelled = Color(0xFFDC143C);
  static const Color statusCompleted = Color(0xFF6B7280);
  static const Color statusConfirmed = Color(0xFFD4AF37);
  
  // Room Type Colors
  static const Color roomSingle = Color(0xFFD4AF37);
  static const Color roomDouble = Color(0xFFFFD700);
  static const Color roomStudio = Color(0xFFC9B037);
}