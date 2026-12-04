import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/buttons/note_back_button.dart';
import 'package:qever/common/widgets/custom_container/chamfered_container.dart';
import 'package:qever/common/widgets/custom_container/squircle_container.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: NoteBackButton(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ChamferedContainer(),
            SizedBox(height: 4,),
            SquircleContainer(),
            
          ],
        ),
      ),
    );
  }
}
