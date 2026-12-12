import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/buttons/note_icon_button_outlined.dart';
import 'package:qever/features/notes/screens/favourites_page.dart';
import 'package:qever/features/notes/screens/menu_page.dart';

class ActionsButtons extends StatelessWidget {
  const ActionsButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        NoteIconButtonOutlined(
          size: 20,
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FavouritesPage(),
            ),
          ),
          icon: FontAwesomeIcons.solidStar,
        ),
        SizedBox(width: 16),
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: NoteIconButtonOutlined(
            icon: FontAwesomeIcons.bars,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MenuPage(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
