import 'package:flutter/widgets.dart';
import 'package:qever/common/widgets/custom_shapes/top_right_chamfer_border.dart';

class ChamferedContainer extends StatelessWidget {
  const ChamferedContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(shape: TopRightChamferBorder(),
      ),
    );
  }
}