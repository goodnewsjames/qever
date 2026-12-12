import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qever/common/widgets/banner/guest_mode_banner.dart';
import 'package:qever/core/services/auth_service.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';

class NoNotes extends StatelessWidget {
  const NoNotes({
    super.key,
    required this.text,
    required this.isFavoritePage,
  });
  final String text;
  final bool isFavoritePage;

  @override
  Widget build(BuildContext context) {
    final noteProvider = context.watch<NotesProvider>();
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment:
                  CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 100),
                Image.asset(
                  "assets/images/person.png",
                  width:
                      MediaQuery.of(context).size.width *
                      0.75,
                ),
                SizedBox(height: 32),
                Text(
                  text,
                  style: GoogleFonts.manrope(
                    fontSize: 18,

                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),

        if (AuthService.isAnonymousUser &&
            !noteProvider.isBannerDismissed &&
            !isFavoritePage)
          Positioned(
            top: 0,
            left: 16,
            right: 16,
            child: Dismissible(
              key: const ValueKey('guest_banner'),
              onDismissed: (direction) async {
                await noteProvider
                    .toogleIsBannerDismissed();
              },
              child: const GuestModeBanner(),
            ),
          ),
        if (AuthService.isAnonymousUser &&
            noteProvider.isBannerDismissed &&
            !isFavoritePage)
          Positioned(
            right: 10,
            top: -10,
            child: IconButton(
              onPressed: () async {
                await noteProvider
                    .toogleIsBannerDismissed();
              },
              icon: Icon(
                Icons.error_outline_rounded,
                color: primary,
              ),
            ),
          ),
      ],
    );
  }
}
