import 'package:fleather/fleather.dart';
import 'package:material_ui/material_ui.dart';

class NoteToolbar extends StatelessWidget {
  const NoteToolbar({
    super.key,
    required this.controller,
    required this.editorKey,
  });
  final FleatherController controller;
  final GlobalKey<EditorState> editorKey;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: FleatherToolbar.basic(
        controller: controller,
        editorKey: editorKey,
        padding: EdgeInsets.zero,
        
      
      ),
    );
  }
}