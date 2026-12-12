import 'package:fleather/fleather.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/theme/editor_themes/editor_theme.dart';
import 'package:qever/features/notes/controllers/new_note_controller.dart';
import 'package:qever/features/notes/screens/widgets/note_metadata.dart';

class EditorWidget extends StatelessWidget {
  const EditorWidget({
    super.key,
    required this.scrollController,
    required this.titleFocusNode,
    required this.titleController,
    required this.newNoteController,
    required this.contentFocusNode,
    required this.fleatherController,
    required GlobalKey<EditorState> editorKey,
  }) : _editorKey = editorKey;

  final ScrollController scrollController;
  final FocusNode titleFocusNode;
  final TextEditingController titleController;
  final NewNoteController newNoteController;
  final FocusNode contentFocusNode;
  final FleatherController fleatherController;
  final GlobalKey<EditorState> _editorKey;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: CustomScrollView(

        controller: scrollController,
        slivers: [
          SliverToBoxAdapter(

            child: Column(
              children: [
                TextFormField(
                  focusNode: titleFocusNode,
                  controller: titleController,
                  maxLines: 3,
                  minLines: 1,
                  textCapitalization:
                      TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  onChanged: (newValue) {
                    newNoteController.title = newValue;
                  },
                  onEditingComplete: () =>
                      contentFocusNode.requestFocus(),
                  decoration: InputDecoration(
                    hintText: "Title here",
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: grey300),
                  ),
                ),
                NoteMetadata(note: newNoteController.note),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                  ),
                  child: Divider(
                    color: grey500,
                    thickness: 2,
                    height: 32,
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.only(bottom: 32),
            sliver: SliverFillRemaining(
              hasScrollBody: false,
              child: FleatherTheme(
                data: EditorTheme.light(),
                child: FleatherEditor(
                  scrollPhysics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.only(left: 4, right: 4,),
                  focusNode: contentFocusNode,
                  controller: fleatherController,
                  editorKey: _editorKey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
