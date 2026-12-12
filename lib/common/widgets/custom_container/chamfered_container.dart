import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/custom_shapes/top_right_chamfer_border.dart';
import 'package:qever/core/utils/constants/constants.dart';

class ChamferedContainer extends StatelessWidget {
  const ChamferedContainer({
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
        height: 56,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16,),
        decoration: ShapeDecoration(
          shape: TopRightChamferBorder(chamferSize: 18),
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
                      color: black.withValues(alpha: 0.7)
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
