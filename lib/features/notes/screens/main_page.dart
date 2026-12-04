import 'package:qever/common/widgets/buttons/note_fab.dart';
import 'package:qever/common/widgets/buttons/note_icon_button_outlined.dart';
import 'package:qever/common/widgets/dialogs/dialogs.dart';
import 'package:qever/common/widgets/layouts/note_grid.dart';
import 'package:qever/common/widgets/layouts/note_list.dart';
import 'package:qever/common/widgets/search_fields.dart';
import 'package:qever/common/widgets/view_options.dart';
import 'package:qever/features/notes/controllers/new_note_controller.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:qever/features/notes/controllers/trash_controller.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/features/notes/screens/new_or_edit_note_page.dart';
import 'package:qever/core/services/auth_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:qever/features/notes/screens/widgets/no_notes.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Qever"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: NoteIconButtonOutlined(
              icon: FontAwesomeIcons.bars,
              onPressed: () async {
                final bool shouldLogout =
                    await showConfirmationDialog(
                      context: context,
                      dialog:
                          "Do you want to sign out of the app?",
                    ) ??
                    false;
                if (shouldLogout && context.mounted) {
                  final notesProvider =
                      Provider.of<NotesProvider>(
                        context,
                        listen: false,
                      );
                  final trashController =
                      Provider.of<TrashController>(
                        context,
                        listen: false,
                      );

                  await notesProvider.clearAllNotes();
                  trashController.clearTrash();
                  await AuthService.logout();
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: NoteFab(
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
      body: SafeArea(
        child: Consumer<NotesProvider>(
          builder: (context, noteProvider, child) {
            final List<Note> notes = noteProvider.notes;
            return notes.isEmpty &&
                    noteProvider.searchTerm.isEmpty
                ? RefreshIndicator(
                  onRefresh: ()=> noteProvider.loadAllNotes(),
                  child: const NoNotes())
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0,),
                    child: RefreshIndicator(
                      onRefresh: () => noteProvider.loadAllNotes(),
                      child: Column(
                        children: [
                          SearchField(),
                          if (notes.isNotEmpty) ...[
                            const ViewOptions(),
                            Expanded(
                              child: noteProvider.isGrid
                                  ? NoteGrid(notes: notes)
                                  : NoteList(notes: notes),
                            ),
                          ] else
                            Expanded(
                              child: Center(
                                child: Text(
                                  'No notes found for your query!',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}
