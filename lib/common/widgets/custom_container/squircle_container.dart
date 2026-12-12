import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/custom_shapes/bottom_right_squircle_border.dart';
import 'package:qever/core/utils/constants/constants.dart';

class SquircleContainer extends StatelessWidget {
  const SquircleContainer({
    super.key,
    required this.text,
    required this.leadingIcon,
    this.trailingIcon = Icons.chevron_right_rounded,
    required this.onPressed,
  });
  final String text;
  final IconData leadingIcon;
  final IconData trailingIcon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16,
        ),
        width: double.infinity,
        height: 56,
        decoration: ShapeDecoration(
          shape: BottomRightSquircleBorder(
            squircleRadius: 35,
          ),
          color: primary.withValues(alpha: 0.2),
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(leadingIcon),
                  SizedBox(width: 16),
                  Text(
                    text,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                      color: black.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(trailingIcon),
          ],
        ),
      ),
    );
  }
}
