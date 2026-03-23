import 'package:flutter/material.dart';

class SciFiTheme {
  static const Color backgroundDark = Color(0xFF071019);
  static const Color backgroundLight = Color(0xFF102033);
  static const Color panelBackground = Color(0x880B1829);
  
  static const Color cyanPrimary = Color(0xFF00E5FF);
  static const Color cyanDim = Color(0xFF007A88);
  
  static const Color textWhite = Colors.white;
  static const Color textGrey = Color(0xFF8B9BB4);
  
  static const Color redDanger = Color(0xFFFF3D00);
  static const Color amberWarning = Color(0xFFFFC400);
  static const Color greenSafe = Color(0xFF00E676);

  static ThemeData get theme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundDark,
      primaryColor: cyanPrimary,
      fontFamily: 'Cairo', // Assume Cairo for Arabic
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: textWhite, fontSize: 14),
        titleLarge: TextStyle(color: cyanPrimary, fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}
