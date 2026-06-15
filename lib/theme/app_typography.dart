import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTypography {
  static TextStyle get displayHero => GoogleFonts.plusJakartaSans(
        fontSize: 42,
        fontWeight: FontWeight.w800,
        height: 1.1,
        letterSpacing: -0.02,
      );

  static TextStyle get headlineLg => GoogleFonts.plusJakartaSans(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        height: 1.2,
      );

  static TextStyle get headlineLgMobile => GoogleFonts.plusJakartaSans(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        height: 1.2,
      );

  static TextStyle get bodyLarge => GoogleFonts.quicksand(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.5,
      );

  static TextStyle get bodyMain => GoogleFonts.quicksand(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.5,
      );

  static TextStyle get labelBold => GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: 0.05,
      );
}
