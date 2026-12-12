import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/theme/appbar_theme/appbar_theme.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    textTheme: GoogleFonts.interTextTheme(),
    colorScheme: ColorScheme.fromSeed(seedColor: primary),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: primary,
      selectionHandleColor: primary,
    ),
    scaffoldBackgroundColor: splashBackground,
    appBarTheme:  QAppBarTheme.lightAppBarTheme
  );
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    textTheme: GoogleFonts.interTextTheme(),
    colorScheme: ColorScheme.fromSeed(seedColor: primary,
    brightness: Brightness.dark
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: splashBackground,
      selectionHandleColor: splashBackground,
    ),
    scaffoldBackgroundColor: darkBackground,
    appBarTheme:  QAppBarTheme.darkAppBarTheme
  );
}
