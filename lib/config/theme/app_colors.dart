import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Couleurs principales
  static const Color primary = Color(0xFF00C853);
  static const Color primaryDark = Color(0xFF009624);
  static const Color primaryLight = Color(0xFF5EFC82);

  // Accent / Doré
  static const Color accent = Color(0xFFFFD700);
  static const Color accentDark = Color(0xFFC7A600);
  static const Color accentLight = Color(0xFFFFE44D);

  // Fond sombre
  static const Color background = Color(0xFF0A0E21);
  static const Color backgroundLight = Color(0xFF1A1F3A);
  static const Color surface = Color(0xFF1D2234);
  static const Color surfaceLight = Color(0xFF252B42);

  // Cartes
  static const Color cardDark = Color(0xFF161B2E);
  static const Color cardBorder = Color(0xFF2A3050);

  // Texte
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B8D1);
  static const Color textMuted = Color(0xFF6B7394);

  // Status
  static const Color success = Color(0xFF00E676);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFAB00);
  static const Color info = Color(0xFF448AFF);

  // Live
  static const Color liveRed = Color(0xFFFF1744);
  static const Color liveGlow = Color(0x40FF1744);

  // Gradient principal
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00C853), Color(0xFF00E676)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF0A0E21), Color(0xFF1A1F3A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFFD700), Color(0xFFFFA000)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1D2234), Color(0xFF161B2E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
