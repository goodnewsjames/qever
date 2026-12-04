import 'package:flutter/widgets.dart';
import 'package:qever/common/widgets/custom_shapes/bottom_right_squircle_border.dart';

class SquircleContainer extends StatelessWidget {
  const SquircleContainer({super.key});



  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(shape: BottomRightSquircleBorder(),
      ) ,
    );
  }
}