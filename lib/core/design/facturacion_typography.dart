import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'facturacion_colors.dart';

class FacturacionTypography {
  final BuildContext context;

  FacturacionColors get orangeColors => FacturacionColors();

  FacturacionTypography({
    required this.context,
  });

  TextStyle? get displayLarge => GoogleFonts.montserrat(
        fontSize: 36,
        fontWeight: FontWeight.w600,
      );

  TextStyle? get displayMedium =>
      GoogleFonts.montserrat(
            fontSize: 27,
            fontWeight: FontWeight.w600,
          );

  TextStyle? get displaySmall =>
      GoogleFonts.montserrat(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          );

  TextStyle? get headlineLarge =>
     GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          );

  TextStyle? get headlineMedium =>
      GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          );

  TextStyle? get headlineSmall =>
      GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          );

  TextStyle? get titleLarge =>
      GoogleFonts.montserrat(
            fontSize: 18,
            fontWeight: FontWeight.w400,
          );

  TextStyle? get titleMedium =>
      GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          );

  TextStyle? get titleSmall =>
      GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          );

  TextStyle? get bodyLarge => GoogleFonts.montserrat(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      );

  TextStyle? get bodyMedium => GoogleFonts.montserrat(
        fontSize: 13,
        fontWeight: FontWeight.w400,
      );

  TextStyle? get bodySmall => GoogleFonts.montserrat(
        fontSize: 11,
        fontWeight: FontWeight.w400,
      );

  TextStyle? get labelLarge => GoogleFonts.montserrat(
        fontSize: 18,
        fontWeight: FontWeight.w500,
      );

  TextStyle? get labelMedium =>
      GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          );

  TextStyle? get labelSmall => GoogleFonts.montserrat(
        fontSize: 9,
        fontWeight: FontWeight.w500,
      );
}
