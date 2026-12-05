import 'package:flutter/material.dart';

/// LeMaSin Design Tokens - Color Palette
/// Extracted from Figma Make (index.css)
class AppColors {
  AppColors._();

  // Brand & Interactive
  static const Color primary = Color(0xFF3B82F6); // #3b82f6 (Brand Accent)
  static const Color primaryDark = Color(0xFF1E3A8A); // #1e3a8a (Brand Primary)
  static const Color interactive = Color(0xFF1D4ED8); // #1d4ed8
  static const Color active = Color(0xFF2563EB); // #2563eb

  // Dark Theme Colors (Default)
  static const Color darkBackground = Color(0xFF0D0E15); // #0d0e15
  static const Color darkSecondary = Color(0xFF151722); // #151722
  static const Color darkCard = Color(0xFF1B1E2B); // #1b1e2b
  static const Color darkBorder = Color(0xFF292D3A); // #292d3a
  static const Color darkFieldBorder = Color(0xFF354056); // #354056
  static const Color darkInputBg = Color(0xFF1B2030); // #1b2030
  static const Color darkText = Color(0xFFFFFFFF); // #ffffff
  static const Color darkMuted = Color(0xFFA1A7B5); // #a1a7b5
  static const Color darkSubtext = Color(0xFF73839D); // #73839d
  static const Color darkLink = Color(0xFF75A9FF); // #75a9ff

  // Secondary Button Colors
  static const Color btnSecondaryBg = Color(0xFF202736); // #202736
  static const Color btnSecondaryBorder = Color(0xFF323B4E); // #323b4e
  static const Color btnSecondaryText = Color(0xFFC6CFDF); // #c6cfdf

  // Selected State Colors (Role Cards & Pills)
  static const Color selectedBorder = Color(0xFF478CED); // #478ced
  static const Color selectedBg = Color(0xFF1C3153); // #1c3153
  static const Color selectedText = Color(0xFF9AC3FF); // #9ac3ff

  // Icon Box Colors
  static const Color iconBoxBlueBg = Color(0xFF1E3255); // #1e3255
  static const Color iconBoxBlueText = Color(0xFF71AAFF); // #71aaff
  static const Color iconBoxPurpleBg = Color(0xFF302744);
  static const Color iconBoxPurpleText = Color(0xFFB491ED);

  // Light Theme Colors
  static const Color lightBackground = Color(0xFFF3F5FA); // #f3f5fa
  static const Color lightSecondary = Color(0xFFFFFFFF); // #ffffff
  static const Color lightCard = Color(0xFFFFFFFF); // #ffffff
  static const Color lightBorder = Color(0xFFDCE2EC); // #dce2ec
  static const Color lightInputBg = Color(0xFFF3F5FA); // #f3f5fa
  static const Color lightText = Color(0xFF182237); // #182237
  static const Color lightMuted = Color(0xFF626E83); // #626e83

  // Status Colors
  static const Color success = Color(0xFF22C55E); // #22c55e
  static const Color warning = Color(0xFFF59E0B); // #f59e0b
  static const Color error = Color(0xFFEF4444); // #ef4444

  // Blue Chip Fill
  static const Color blueChipBg = Color(0xFF203250);
  static const Color blueChipText = Color(0xFF9CBCF7);
}
