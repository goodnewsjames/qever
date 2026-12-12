import 'package:qever/common/widgets/banner/guest_mode_banner.dart';
import 'package:qever/common/widgets/layouts/note_grid.dart';
import 'package:qever/common/widgets/layouts/note_list.dart';
import 'package:qever/common/widgets/text_field/search_fields.dart';
import 'package:qever/common/widgets/view_option/view_options.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:qever/core/services/auth_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qever/features/notes/models/note.dart';
import 'package:qever/features/notes/screens/widgets/action_buttons.dart';
import 'package:qever/features/notes/screens/widgets/floating_action_button.dart';
import 'package:qever/features/notes/screens/widgets/no_notes.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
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
      canPop: _searchController.text.isEmpty,
      onPopInvokedWithResult: (didpop, result) {
        if (didpop) return;
        _searchController.clear();
      },
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 50,
          titleSpacing: 4,
          leading: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(left:  16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  'assets/splash/android-12-light.png',
                  width: 40,
                  height: 40,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          title: Text("Qever", style: TextStyle(fontSize: 28),),
          actions: [ActionsButtons()],
        ),
        floatingActionButton: FabWidget(),
        body: Consumer<NotesProvider>(
          builder: (context, noteProvider, child) {
            final List<Note> notes = noteProvider.notes;
            return notes.isEmpty &&
                    noteProvider.searchTerm.isEmpty
                ? const NoNotes(
                  isFavoritePage: false,
                  text:
                      "You dont have any notes yet\nStart creating notes by clicking the Plus button below",
                )
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                    ),
                    child: Column(
                      children: [
                        if (AuthService.isAnonymousUser &&
                            !noteProvider
                                .isBannerDismissed)
                          Dismissible(
                            key: ValueKey('guest_banner'),
                            onDismissed: (direction) async {
                              await noteProvider
                                  .toogleIsBannerDismissed();
                            },
                            child: GuestModeBanner(),
                          ),
                        Row(
                          children: [
                            Expanded(
                              child: SearchField(
                                hintText:
                                    "Search for notes...",
                                controller:
                                    _searchController,
                              ),
                            ),
                            if (AuthService
                                    .isAnonymousUser &&
                                noteProvider
                                    .isBannerDismissed)
                              IconButton(
                                padding:
                                    EdgeInsets.symmetric(
                                      horizontal: 0,
                                    ),
                                onPressed: () async {
                                  await noteProvider
                                      .toogleIsBannerDismissed();
                                },
                                icon: Icon(
                                  Icons
                                      .error_outline_rounded,
                                  color: primary,
                                ),
                              ),
                          ],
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
                  );
          },
        ),
      ),
    );
  }
}
