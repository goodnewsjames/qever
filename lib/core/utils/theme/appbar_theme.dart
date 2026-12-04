import 'package:material_ui/material_ui.dart';
import 'package:qever/core/utils/constants/constants.dart';

class QAppBarTheme {
  QAppBarTheme._();

  static const lightAppBarTheme = AppBarThemeData(
    backgroundColor: Colors.transparent,
    titleTextStyle: TextStyle(
      color: primary,
      fontSize: 32,
      fontFamily: "Recoleta",
      fontWeight: FontWeight.bold,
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
