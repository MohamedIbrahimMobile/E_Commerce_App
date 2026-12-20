import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// PRIME typography powered by the google_fonts package.
abstract final class AppStyles {
  // Space Grotesk — display and headlines
  static TextStyle get displayLarge =>
      GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.bold);

  static TextStyle get displayLargeMobile =>
      GoogleFonts.spaceGrotesk(fontSize: 32, fontWeight: FontWeight.w700);

  static TextStyle get headlineLarge =>
      GoogleFonts.spaceGrotesk(fontSize: 34, fontWeight: FontWeight.w700);

  static TextStyle get headlineLargeMobile =>
      GoogleFonts.spaceGrotesk(fontSize: 24, fontWeight: FontWeight.w700);

  static TextStyle get headlineMedium =>
      GoogleFonts.spaceGrotesk(fontSize: 20, fontWeight: FontWeight.w700);

  static TextStyle get headlineSmall =>
      GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.bold);

  // Plus Jakarta Sans — titles, body and labels
  static TextStyle get appBarTitle =>
      GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w700);

  static TextStyle get titleMedium =>
      GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700);

  static TextStyle get titleSmall =>
      GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600);

  static TextStyle get bodyMedium =>
      GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w400);

  static TextStyle get bodySmall =>
      GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w400);

  static TextStyle get labelLarge =>
      GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700);

  static TextStyle get labelSmall =>
      GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.bold);

  // JetBrains Mono — prices and numeric values
  static TextStyle get monoLarge =>
      GoogleFonts.jetBrainsMono(fontSize: 20, fontWeight: FontWeight.bold);

  static TextStyle get monoMedium =>
      GoogleFonts.jetBrainsMono(fontSize: 14, fontWeight: FontWeight.w600);

  static TextStyle get monoSmall =>
      GoogleFonts.jetBrainsMono(fontSize: 12, fontWeight: FontWeight.bold);

  static TextStyle get price => monoMedium;
}
