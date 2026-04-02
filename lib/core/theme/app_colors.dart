import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary brand color taken from the login button background.
  static const Color primary = Color(0xFFFF8C1A);
  static const Color primaryDark = Color(0xFFE07A16);
  static const Color primaryLight = Color(0xFFFFC247);

  // Supporting accent tones visible across the cart/profile/home designs.
  static const Color accentAmber = Color(0xFFF4C430);
  static const Color accentGold = Color(0xFFFFD65C);
  static const Color warning = Color(0xFFFFB547);
  static const Color danger = Color(0xFFFF2D2D);
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF00C9A7);

  // Light shopping experience palette.
  static const Color scaffoldBackground = Color(0xFFFFF8EA);
  static const Color secondaryBackground = Color(0xFFF7F4EE);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFCF6);
  static const Color inputBackground = Color(0xFFF4F1EA);
  static const Color border = Color(0xFFE8E1D6);

  // Dark login experience palette.
  static const Color darkBackground = Color(0xFF1F1B18);
  static const Color darkSurface = Color(0xFF2A241F);
  static const Color darkInputFill = Color(0xFF2B2520);

  // Typography and icon colors.
  static const Color textPrimary = Color(0xFF181411);
  static const Color textSecondary = Color(0xFF8C7F73);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFFA39588);
  static const Color iconPrimary = Color(0xFF2E2925);
  static const Color iconMuted = Color(0xFFB6ADA3);

  // Utility colors.
  static const Color shadow = Color(0x14000000);
  static const Color transparent = Colors.transparent;

  // Reusable gradients seen in the login button and profile avatar.
  static const LinearGradient primaryGradient = LinearGradient(
    colors: <Color>[Color(0xFFFFB11A), Color(0xFFFF7F21)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient avatarGradient = LinearGradient(
    colors: <Color>[Color(0xFFFFD54A), Color(0xFFFF9326)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
