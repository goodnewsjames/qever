import 'package:qever/core/utils/constants/constants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class FabButton extends StatelessWidget {
  const FabButton({super.key, required this.onPressed});
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: black, offset: Offset(2, 2)),
        ],
      ),
      child: FloatingActionButton(
        backgroundColor: primary,
        foregroundColor: white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: black),
        ),
        onPressed: onPressed,
        child: FaIcon(FontAwesomeIcons.plus),
      ),
    );
  }
}
