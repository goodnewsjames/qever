import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qever/common/widgets/buttons/note_fab.dart';
import 'package:qever/features/notes/controllers/new_note_controller.dart';
import 'package:qever/features/notes/screens/new_or_edit_note_page.dart';

class FabWidget extends StatelessWidget {
  const FabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0, right: 16),
      child: FabButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChangeNotifierProvider(
                create: (context) => NewNoteController(),
                child: NewOrEditNotePage(isNewNote: true),
              ),
            ),
          );
        },
      ),
    );
  }
}
