import 'package:qever/core/utils/constants/constants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NoteIconButtonOutlined extends StatelessWidget {
  const NoteIconButtonOutlined({
    super.key,
    required this.icon,
    required this.onPressed,
    this.padding,
    this.size
  });
  final FaIconData icon;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? padding;
  final double? size;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: padding,
      onPressed: onPressed,
      icon: FaIcon(icon, size: size),
      style: IconButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        side: BorderSide(color: black),
      ),
    );
  }
}
