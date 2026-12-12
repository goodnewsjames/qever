import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/banner/dismiss_nudge_animation.dart';
import 'package:qever/common/widgets/buttons/note_button.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/authentication/screens/registration_page.dart';

class GuestModeBanner extends StatelessWidget {
  const GuestModeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: DismissNudgeAnimation(
        child: MaterialBanner(
          padding: const EdgeInsets.symmetric(
            vertical: 4.0,
            horizontal: 8,
          ),
          backgroundColor: primary.withValues(alpha: 0.5),
          content: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Guest Mode:",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                TextSpan(
                  text:
                      " Your notes are stored locally. Create an account to enable cloud backup.",
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          actions: [
            NoteButton(
              child: Text(
                'Sign Up',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return RegistrationPage();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
