import 'package:flutter/material.dart';

/// Design tokens and nature-inspired color palette for MediPlant
class AppColors {
  AppColors._();

  // Primary Earth & Botanical Greens
  static const Color primaryDark = Color(0xFF0F3826);
  static const Color primary = Color(0xFF1B5E3C);
  static const Color primaryLight = Color(0xFF2E8B57);
  static const Color primaryAccent = Color(0xFF40C075);
  static const Color primarySubtle = Color(0xFFE8F5EE);

  // Mint & Sage Highlights
  static const Color sage = Color(0xFF87A987);
  static const Color mint = Color(0xFFB7E4C7);
  static const Color lightMint = Color(0xFFD8F3DC);

  // Warm Amber & Herbal Accents
  static const Color amberHoney = Color(0xFFDDA15E);
  static const Color warmEarth = Color(0xFFBC6C25);
  static const Color amberLight = Color(0xFFFEFAE0);

  // Status & Confidence Colors
  static const Color confidenceHigh = Color(0xFF2D6A4F);
  static const Color confidenceMedium = Color(0xFFE76F51);
  static const Color confidenceLow = Color(0xFFD90429);
  static const Color verifiedBadge = Color(0xFF1D3557);
  static const Color warning = Color(0xFFF4A261);
  static const Color info = Color(0xFF457B9D);

  // Neutral Colors (Light Theme)
  static const Color backgroundLight = Color(0xFFF6F8F6);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceSubtleLight = Color(0xFFEEF2EE);
  static const Color textPrimaryLight = Color(0xFF1A2621);
  static const Color textSecondaryLight = Color(0xFF5B6E64);
  static const Color textMutedLight = Color(0xFF8E9E95);
  static const Color borderLight = Color(0xFFDFE6E1);

  // Neutral Colors (Dark Theme)
  static const Color backgroundDark = Color(0xFF0D1813);
  static const Color surfaceDark = Color(0xFF14241D);
  static const Color surfaceSubtleDark = Color(0xFF1C3027);
  static const Color textPrimaryDark = Color(0xFFF1F6F3);
  static const Color textSecondaryDark = Color(0xFFA5B8AD);
  static const Color textMutedDark = Color(0xFF6B7F74);
  static const Color borderDark = Color(0xFF273F33);

  // Gradients
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0F3826), Color(0xFF1B5E3C), Color(0xFF2E8B57)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF2F7F4)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF40C075), Color(0xFF2E8B57)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
