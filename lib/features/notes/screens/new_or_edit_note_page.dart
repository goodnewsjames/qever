import 'dart:async' show Timer;

import 'package:google_fonts/google_fonts.dart';
import 'package:qever/common/widgets/buttons/note_back_button.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/notes/controllers/new_note_controller.dart';
import 'package:fleather/fleather.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qever/features/notes/screens/widgets/editor_widget.dart';
import 'package:qever/features/notes/screens/widgets/note_toolbar.dart';

class NewOrEditNotePage extends StatefulWidget {
  const NewOrEditNotePage({
    super.key,
    required this.isNewNote,
  });

  final bool isNewNote;

  @override
  State<NewOrEditNotePage> createState() =>
      _NewOrEditNotePageState();
}

class _NewOrEditNotePageState
    extends State<NewOrEditNotePage>
    with WidgetsBindingObserver {
  late final NewNoteController newNoteController;
  late final TextEditingController titleController;
  late final FleatherController fleatherController;
  late final FocusNode titleFocusNode;
  late final FocusNode contentFocusNode;
  late final ScrollController scrollController;
  final GlobalKey<EditorState> _editorKey =
      GlobalKey<EditorState>();
  Timer? _autoSaveTimer;
  bool isKeyboardDismissed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    scrollController = ScrollController();
    newNoteController = context.read<NewNoteController>();
    fleatherController = FleatherController(
      document: newNoteController.content,
    );
    fleatherController.addListener(_startAutoSaveTimer);
    titleFocusNode = FocusNode();
    contentFocusNode = FocusNode();
    titleController = TextEditingController(
      text: newNoteController.title,
    );
    WidgetsBinding.instance.addPostFrameCallback((
      timeStamp,
    ) {
      if (widget.isNewNote) {
        titleFocusNode.requestFocus();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _saveNote();
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _autoSaveTimer?.cancel();
    scrollController.dispose();
    fleatherController.removeListener(_startAutoSaveTimer);
    fleatherController.dispose();
    titleController.dispose();
    titleFocusNode.dispose();
    contentFocusNode.dispose();
    super.dispose();
  }

  void _startAutoSaveTimer() {
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer(const Duration(seconds: 5), () {
      if (newNoteController.canSaveNote) {
        _saveNote();
      }
    });
  }

  void _saveNote() {
    newNoteController.content = fleatherController.document;
    if (newNoteController.canSaveNote) {
      try {
        newNoteController.saveNote(context);
      } catch (e) {
        debugPrint("Save failed during disposal: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didpop, result) {
        if (didpop) return;
        isKeyboardDismissed = true;
        contentFocusNode.unfocus();
        _saveNote();
        if (!context.mounted) return;
        Navigator.pop(context);
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: splashBackground,
        appBar: AppBar(
          leadingWidth: 64,
          title: Text(
            widget.isNewNote ? "New Note" : "Edit Note",
            style: GoogleFonts.poppins(
              color: primary,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          leading: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: NoteBackButton(),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
            ),
            child: Column(
              children: [
                EditorWidget(
                  contentFocusNode: contentFocusNode,
                  editorKey: _editorKey,
                  fleatherController: fleatherController,
                  newNoteController: newNoteController,
                  scrollController: scrollController,
                  titleController: titleController,
                  titleFocusNode: titleFocusNode,
                ),

                ListenableBuilder(
                      listenable: contentFocusNode,
                      builder: (context, child) {
                        if (!contentFocusNode.hasFocus) {
                          return const SizedBox.shrink();
                        }
                        
                    
                        return NoteToolbar(
                          controller: fleatherController,
                          editorKey: _editorKey,
                        );
                      },
                    )
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
