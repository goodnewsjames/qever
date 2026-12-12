import 'package:qever/common/widgets/buttons/note_back_button.dart';
import 'package:qever/common/widgets/layouts/note_grid.dart';
import 'package:qever/common/widgets/layouts/note_list.dart';
import 'package:qever/common/widgets/text_field/search_fields.dart';
import 'package:qever/common/widgets/view_option/view_options.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qever/features/notes/screens/widgets/no_notes.dart';

class FavouritesPage extends StatefulWidget {
  const FavouritesPage({super.key});

  @override
  State<FavouritesPage> createState() =>
      _FavouritesPageState();
}

class _FavouritesPageState extends State<FavouritesPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    final notesProvider = context.read<NotesProvider>();
    _searchController = TextEditingController()
      ..addListener(() {
        notesProvider.searchTerm = _searchController.text;
      });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didpop, result) {
        if (didpop) return;
        _searchController.clear();
        if (!context.mounted) return;
        Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 64,
          titleSpacing: 12,
          leading: Padding(
            padding: const EdgeInsets.only(left: 8),

            child: NoteBackButton(),
          ),
          title: Text(
            "Favourite Notes",
          ),
        ),

        body: Consumer<NotesProvider>(
          builder: (context, noteProvider, child) {
            final List<Note> notes =
                noteProvider.favoriteNotes;
            return notes.isEmpty &&
                    noteProvider.searchTerm.isEmpty
                ? RefreshIndicator(
                    onRefresh: () async {
                      await noteProvider.loadAllNotes();
                    },
                    child: const NoNotes(
                      isFavoritePage: true,
                      text:
                          "You dont have any Favorite notes yet\nStart adding up your favourite notes",
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                    ),
                    child: RefreshIndicator(
                      onRefresh: () async {
                        await noteProvider.loadAllNotes();
                      },
                      child: Column(
                        children: [
                          SearchField(
                            hintText:
                                "Search in Favourite Notes...",
                            controller: _searchController,
                          ),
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
                                  'No notes found for your search!',
                                  textAlign:
                                      TextAlign.center,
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
