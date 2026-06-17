import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary colors from design
  static const Color gold = Color(0xFFC9A84C);
  static const Color cream = Color(0xFFF0EBE0);
  static const Color darkBg = Color(0xFF071A12);
  static const Color darkPanel = Color(0xFF0D3527);
  static const Color darkBgAlt = Color(0xFF0A2318);

  // Category colors
  static const Color morningColor = Color(0xFFC9A84C);
  static const Color eveningColor = Color(0xFF14B8A6);
  static const Color sleepColor = Color(0xFF7C3AED);
  static const Color prayerColor = Color(0xFF059669);
  static const Color quranColor = Color(0xFFDC2626);
  static const Color generalColor = Color(0xFFD97706);

  // Accent colors
  static const Color fireOrange = Color(0xFFF97316);
  static const Color lightGray = Color(0xFF808080);

  static const Color panelColor = Color.fromARGB(13, 255, 255, 255); // rgba(255,255,255,0.05)
  static const Color panelBorderColor = Color.fromARGB(18, 255, 255, 255); // rgba(255,255,255,0.07)
  static const Color lightText = Color.fromARGB(200, 240, 235, 224); // rgba(240,235,224,0.7)
  static const Color faintText = Color.fromARGB(128, 240, 235, 224); // rgba(240,235,224,0.5)
  static const Color veryFaintText = Color.fromARGB(77, 240, 235, 224); // rgba(240,235,224,0.3)

  // Utility
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }

  static Color getGradientColor(Color color, {required bool darker}) {
    return Color.lerp(color, darkBg, darker ? 0.3 : 0.1) ?? color;
  }
}

class AppTheme {
  static TextStyle arabicTitle({
    Color color = AppColors.gold,
    double fontSize = 32,
    FontWeight fontWeight = FontWeight.bold,
  }) {
    return GoogleFonts.cairo(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle arabicText({
    Color color = AppColors.gold,
    double fontSize = 16,
  }) {
    return GoogleFonts.cairo(
      fontSize: fontSize,
      color: color,
    );
  }

  static TextStyle englishTitle({
    Color color = AppColors.cream,
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.bold,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle englishText({
    Color color = AppColors.cream,
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  static TextStyle labelText({
    Color color = AppColors.veryFaintText,
    double fontSize = 11,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color,
      letterSpacing: 1.2,
    );
  }

  static ButtonStyle goldButton({
    double height = 56,
    double radius = 16,
  }) {
    return ElevatedButton.styleFrom(
      backgroundColor: AppColors.gold,
      foregroundColor: AppColors.darkBg,
      elevation: 0,
      padding: EdgeInsets.symmetric(vertical: height / 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
