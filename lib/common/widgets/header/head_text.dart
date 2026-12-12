import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qever/core/utils/constants/constants.dart';

class HeaderText extends StatelessWidget {
  const HeaderText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom:  12.0, left: 8),
      child: Text(text, style: GoogleFonts.manrope(
        color: primary,
         fontWeight: FontWeight.w900,
        fontSize: 18
      ),),
    );
  }
}
