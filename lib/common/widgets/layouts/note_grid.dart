import 'package:diff_animated_list/diff_animated_list.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/features/notes/screens/widgets/note_card.dart';
import 'package:material_ui/material_ui.dart';

class NoteGrid extends StatelessWidget {
  const NoteGrid({super.key, required this.notes});
  final List<Note> notes;
  @override
  Widget build(BuildContext context) {
    return 
    
    DiffAnimatedGrid<Note>(
      items: notes,
      itemKey: (note)=> note.id,
      padding: EdgeInsets.only(bottom: 16),
      gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 220,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
      itemBuilder: (context,note, index) {
        return NoteCard(
          key: ValueKey(note.id),
          isInGrid: true, note: note);
      },
    );
  }
}
