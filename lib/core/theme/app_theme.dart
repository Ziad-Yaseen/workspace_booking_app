import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const double radiusSmall = 8;
  static const double radiusMedium = 14;
  static const double radiusLarge = 24;
  static const double radiusPill = 999;

  static ThemeData get darkTheme {
    final borderStyle = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide.none,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF04100F),

      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Color(0xFFC7D4D0),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF1F2C2B).withValues(alpha: 0.6),
        hintStyle: GoogleFonts.cairo(
          fontWeight: FontWeight.w400,
          fontSize: 14.sp,
          color: const Color(0xFF859490),
        ),
        labelStyle: GoogleFonts.cairo(
          fontWeight: FontWeight.w400,
          fontSize: 14.sp,
          color: const Color(0xFFC7D4D0),
        ),
        prefixIconColor: const Color(0xFF859490),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: borderStyle,
        enabledBorder: borderStyle,
        focusedBorder: borderStyle,
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
      ),
    );
  }
}
