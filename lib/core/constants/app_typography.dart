import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Jangan lupa install package ini
import 'app_colors.dart';

class AppTypography {
  static TextStyle h1 = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryNavy,
  );

  static TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.black87,
  );

  static TextStyle labelGold = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.goldMaritime,
  );
}
