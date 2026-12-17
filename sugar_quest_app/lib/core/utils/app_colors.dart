import 'package:flutter/material.dart';

/// Sugar Quest color tokens.
abstract final class AppColors {
  // Brand & backgrounds
  static const Color purple = Color(0xFF8050C5);
  static const Color deepPurple = Color(0xFF6236A3);
  static const Color background = Color(0xFFFEF9F3);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lavender = Color(0xFFF1EAFB);
  static const Color beige = Color(0xFFF7EFE5);

  // Type & borders
  static const Color textPrimary = Color(0xFF30283D);
  static const Color textBody = Color(0xFF62596A);
  static const Color textSecondary = Color(
    0xFF897F8D,
  ); // not for essential small copy
  static const Color textDisabled = Color(
    0xFFB7AEBB,
  ); // not for essential small copy
  static const Color border = Color(0xFFE9E1D8);
  static const Color inputBorder = Color(0xFFD8C8F0);

  // Accents & feedback
  static const Color gold = Color(0xFFF2B51B); // earned rewards only
  static const Color coral = Color(0xFFE8A9A5);
  static const Color sage = Color(0xFFA9C7B5);
  static const Color blue = Color(0xFF91B7D5);
  static const Color error = Color(0xFFD97979);
  static const Color warning = Color(0xFFE8C987);
}
