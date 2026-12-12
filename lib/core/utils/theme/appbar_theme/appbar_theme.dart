import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qever/core/utils/constants/constants.dart';

class QAppBarTheme {
  QAppBarTheme._();

  static final lightAppBarTheme = AppBarThemeData(
    systemOverlayStyle: SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
    backgroundColor: Colors.transparent,
    titleTextStyle: GoogleFonts.manrope(
      color: primary,
      fontSize: 24,
      fontWeight: FontWeight.w900,
    ),
  );
  static const darkAppBarTheme = AppBarThemeData(
    backgroundColor: Colors.transparent,
    titleTextStyle: TextStyle(
      color: primary,
      fontSize: 32,
      fontFamily: "Recoleta",
      fontWeight: FontWeight.bold,
    ),
  );
}
