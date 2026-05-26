import 'package:flutter/material.dart';

/// Centralized color palette for both store themes.
abstract final class AppColors {
  // Fashion — purple / blue premium gradient
  static const fashionPrimary = Color(0xFF6C3CE9);
  static const fashionSecondary = Color(0xFF3B82F6);
  static const fashionAccent = Color(0xFFE879F9);
  static const fashionSurface = Color(0xFFF8F6FF);
  static const fashionCard = Colors.white;
  static const fashionGradientStart = Color(0xFF5B21B6);
  static const fashionGradientEnd = Color(0xFF2563EB);

  // Grocery — green / orange energetic palette
  static const groceryPrimary = Color(0xFF16A34A);
  static const grocerySecondary = Color(0xFFF97316);
  static const groceryAccent = Color(0xFF84CC16);
  static const grocerySurface = Color(0xFFF0FDF4);
  static const groceryCard = Colors.white;
  static const groceryDark = Color(0xFF14532D);

  // Shared neutrals
  static const textPrimary = Color(0xFF1E1B2E);
  static const textSecondary = Color(0xFF6B7280);
  static const textMuted = Color(0xFF9CA3AF);
  static const divider = Color(0xFFE5E7EB);
  static const error = Color(0xFFEF4444);
  static const success = Color(0xFF22C55E);
  static const star = Color(0xFFFBBF24);

  static const fashionGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [fashionGradientStart, fashionGradientEnd],
  );

  static const groceryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [groceryPrimary, grocerySecondary],
  );
}
