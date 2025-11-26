import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Couleurs principales
  static const Color primary = Color(0xFF0077B6);
  static const Color primaryLight = Color(0xFF00A8E8);
  static const Color primaryDark = Color(0xFF005F8C);

  // Couleurs secondaires
  static const Color secondary = Color(0xFFFF6B00);
  static const Color secondaryLight = Color(0xFFFF8833);
  static const Color secondaryDark = Color(0xFFCC5500);

  // Couleurs d'arrière-plan
  static const Color background = Color(0xFFF9F9F9);
  static const Color surface = Colors.white;
  static const Color surfaceGrey = Color(0xFFEEEEEE);

  // Couleurs de texte
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textTertiary = Color(0xFF999999);
  static const Color textWhite = Colors.white;

  // Couleurs d'état
  static const Color success = Color(0xFF00A859);
  static const Color successLight = Color(0xFF00C967);
  static const Color error = Color(0xFFE53935);
  static const Color errorLight = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF29B6F6);

  // Couleurs des véhicules
  static const Color berline = Color(0xFF0077B6);
  static const Color suv = Color(0xFF00A859);
  static const Color minibus = Color(0xFFFF6B00);

  // Autres
  static const Color divider = Color(0xFFE0E0E0);
  static const Color shadow = Color(0x1A000000);
  static const Color overlay = Color(0x80000000);
  static const Color disabled = Color(0xFFBDBDBD);
  static const Color disabledText = Color(0xFF9E9E9E);

  // Dégradés
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}