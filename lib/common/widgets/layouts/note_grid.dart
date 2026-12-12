import 'package:diff_animated_list/diff_animated_list.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/features/notes/screens/widgets/note_card.dart';
import 'package:material_ui/material_ui.dart';

class NoteGrid extends StatelessWidget {
  const NoteGrid({super.key, required this.notes});
  final List<Note> notes;
  @override
  Widget build(BuildContext context) {
    final textScale =
        MediaQuery.textScalerOf(context).scale(14) / 14;
    final cardScale = textScale <= 1.0
        ? 1.0
        : 1.0 + (textScale - 1.0) * 0.35;
    final cardExtent =220.0 * cardScale;

    return DiffAnimatedGrid<Note>(
      items: notes,
      itemKey: (note) => note.id,
      padding: EdgeInsets.only(
        top: cardScale > 1.0 ? 12 : 0,
        bottom: cardScale > 1.0 ? 42 : 16,
      ),
      gridDelegate:
          SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: cardScale > 1.0 ?  cardExtent
                : 220,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,

          ),
      itemBuilder: (context, note, index) {
        return NoteCard(
          key: ValueKey(note.id),
          maxHeight: cardExtent,
          isInGrid: true,
          note: note,
        );
      },
    );
  }
}
