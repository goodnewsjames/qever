import 'package:diff_animated_list/diff_animated_list.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/features/notes/screens/widgets/note_card.dart';
import 'package:material_ui/material_ui.dart';

class NoteList extends StatelessWidget {
  const NoteList({super.key, required this.notes});
  final List<Note> notes;
  @override
  Widget build(BuildContext context) {
    final textScale =
        MediaQuery.textScalerOf(context).scale(14) / 14;
    final cardScale = textScale <= 1.0
        ? 1.0
        : 1.0 + (textScale - 1.0) * 0.5;
    final cardHeight = 110.0 * cardScale;

    return DiffAnimatedList<Note>(
      items: notes,
      itemKey: (note) => note.id,
      padding: EdgeInsets.only(
        top: cardScale > 1.0 ? 12 : 0,
        bottom: cardScale > 1.0 ? 36 : 16,
      ),
      itemBuilder: (context, note, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: NoteCard(
            key: ValueKey(note.id),
            maxHeight: cardScale > 1.0 ? cardHeight : 110,
            isInGrid: false,
            note: note,
          ),
        );
      },
    );
  }
}
