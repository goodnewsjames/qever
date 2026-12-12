import 'package:qever/core/utils/constants/constants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key, required this.controller, required this.hintText});

  final TextEditingController controller;
  final String hintText;

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField>
    with WidgetsBindingObserver {
  late final FocusNode searchFocusNode;
  bool _searchKeyboardWasVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    searchFocusNode = FocusNode();
  }

  @override
  void didChangeMetrics() {
    if (!mounted) return;

    final keyboardIsVisible =
        WidgetsBinding
            .instance
            .platformDispatcher
            .views
            .first
            .viewInsets
            .bottom >
        0;
    if (keyboardIsVisible && searchFocusNode.hasFocus) {
      _searchKeyboardWasVisible = true;
    } else if (!keyboardIsVisible &&
        _searchKeyboardWasVisible) {
      _searchKeyboardWasVisible = false;
      widget.controller.clear();
      searchFocusNode.unfocus();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      focusNode: searchFocusNode,
      controller: widget.controller,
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

        hintText: widget.hintText,
        prefixIcon: Icon(Icons.search, size: 24),
        suffixIcon: ListenableBuilder(
          listenable: widget.controller,
          builder: (context, clearButton) =>
              widget.controller.text.isNotEmpty
              ? clearButton!
              : const SizedBox.shrink(),
          child: GestureDetector(
            onTap: () {
              widget.controller.clear();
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
