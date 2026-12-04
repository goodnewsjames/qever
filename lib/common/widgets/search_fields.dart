import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late final TextEditingController searchController;
  late final NotesProvider notesProvider;
  late final FocusNode searchFocusNode;

  @override
  void initState() {
    super.initState();
    notesProvider = context.read();

    searchController = TextEditingController()
      ..addListener(() {
        notesProvider.searchTerm = searchController.text;
      });
    searchFocusNode = FocusNode();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      focusNode: searchFocusNode,
      controller: searchController,
      decoration: InputDecoration(
        prefixIconConstraints: BoxConstraints(
          minHeight: 42,
          minWidth: 42,
        ),
        suffixIconConstraints: BoxConstraints(
          minHeight: 42,
          minWidth: 42,
        ),
        contentPadding: EdgeInsets.zero,
        isDense: true,
        fillColor: white,
        filled: true,

        hintText: "Search for notes...",
        prefixIcon: Icon(Icons.search, size: 24),
        suffixIcon: ListenableBuilder(
          listenable: searchController,
          builder: (context, clearButton) =>
              searchController.text.isNotEmpty
              ? clearButton!
              : const SizedBox.shrink(),
          child: GestureDetector(
            onTap: () {
              searchController.clear();
              searchFocusNode.unfocus();
            },
            child: Padding(
              padding: const EdgeInsets.only(
                top: 12.0,
                left: 12,
              ),
              child: FaIcon(FontAwesomeIcons.circleXmark),
            ),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: primary),
        ),
      ),
    );
  }
}
