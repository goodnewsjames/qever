import 'package:qever/common/widgets/custom_shapes/squircle_chamfer_border.dart';
import 'package:qever/features/notes/controllers/new_note_controller.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/common/widgets/dialogs/dialogs.dart';
import 'package:qever/core/utils/formatters/date_extensions.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/features/notes/screens/new_or_edit_note_page.dart';
import 'package:qever/features/notes/screens/widgets/note_tag.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class NoteCard extends StatelessWidget {
  const NoteCard({
    super.key,
    required this.isInGrid,
    required this.note,
    this.maxHeight = 220,
  });
  final Note note;
  final bool isInGrid;
  final double maxHeight;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () async {
        final shouldDelete =
            await showConfirmationDialog(
              context: context,
              dialog: "Do you want to delete this note?",
            ) ??
            false;

        if (shouldDelete && context.mounted) {
          context.read<NotesProvider>().deleteNote(note);
        }
      },
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChangeNotifierProvider(
              create: (_) =>
                  NewNoteController()..note = note,
              child: NewOrEditNotePage(isNewNote: false),
            ),
          ),
        );
      },
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight: maxHeight,
            ),
            decoration: ShapeDecoration(
              color: white,
              shape: SquircleChamferBorder(
                chamferSize: 18,
                squircleRadius: 25,
                side: BorderSide(
                  color: primary,
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
              ),
            ),
            padding: EdgeInsets.all(12),
            child: Padding(
              padding: EdgeInsets.only(
                right: 8,
                bottom: !isInGrid ? 12 : 0,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  if (note.title != null) ...[
                    Padding(
                      padding: const EdgeInsets.only(
                        right: 10,
                      ),
                      child: Text(
                        note.title!,
                        overflow: TextOverflow.ellipsis,
                        maxLines: isInGrid ? 2 : 1,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: grey900,
                        ),
                      ),
                    ),
                  ],
                  if (note.tags != null) ...[
                    if (isInGrid)
                      Padding(
                        padding: const EdgeInsets.only(
                          right: 10,
                        ),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              note.tags!.length,
                              (index) => NoteTag(
                                label: note.tags![index],
                              ),
                            ),
                          ),
                        ),
                      ),
                    if (isInGrid) SizedBox(height: 4),
                  ],

                  if (note.content != null)
                    Expanded(
                      child: Text(
                        note.content!,
                        softWrap: true,
                        maxLines: isInGrid ? 8 : 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: grey900,
                        height: 1.2
                        ),
                      ),
                    ),
                    
                ],
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              child: Icon(
                Icons.star_outline_rounded,
                color: grey500,
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Text(
              formatRelativeDate(note.dateModified),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.italic,
                color: grey300,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
