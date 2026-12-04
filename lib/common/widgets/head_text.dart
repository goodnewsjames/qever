import 'package:flutter/widgets.dart';
import 'package:qever/core/utils/constants/constants.dart';

class HeaderText extends StatelessWidget {
  const HeaderText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom:  16.0),
      child: Text(text, style: TextStyle(
        color: primary,
        fontWeight: FontWeight.bold,
        fontSize: 24
      ),),
    );
  }
}
