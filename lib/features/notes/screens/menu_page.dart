import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/buttons/note_back_button.dart';
import 'package:qever/common/widgets/buttons/note_button.dart';
import 'package:qever/common/widgets/custom_container/chamfered_container.dart';
import 'package:qever/common/widgets/custom_container/squircle_container.dart';
import 'package:qever/common/widgets/header/head_text.dart';
import 'package:qever/core/services/auth_service.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/formatters/greeting_texts.dart';
import 'package:qever/core/utils/helper_functions/menu_functions.dart';
import 'package:qever/features/authentication/screens/registration_page.dart';
import 'package:qever/features/notes/screens/widgets/developer_signature.dart';
import 'package:qever/features/notes/screens/widgets/version_indicator.dart';


class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final greetingName = getGreetingName(AuthService.user);
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "Every Thought Matters...",
              style: TextStyle(
                fontSize: 13,
                color: black.withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
        leadingWidth: 64,
        actions: [
          if (!AuthService.isAnonymousUser)
            Padding(
              padding: const EdgeInsets.only(
                right: 16.0,
                top: 8,
                bottom: 8,
              ),
              child: NoteButton(
                onPressed: () => signOut(context),
                child: Text('Sign Out'),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(
                right: 16.0,
                top: 8,
                bottom: 8,
              ),
              child: NoteButton(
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
            ),
        ],
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: NoteBackButton(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Hello $greetingName",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: charcoal,
                ),
              ),
              Text(
                "Hope you're enjoying Qever!",
                style: TextStyle(color: mutedCharcoal),
              ),
              SizedBox(height: 16),
              if (AuthService.isAnonymousUser)
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Keep your notes Safe and Synced",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "Create an account to back up your notes and access them accross devices",
                      style: TextStyle(
                        color: mutedCharcoal,
                      ),
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              HeaderText(text: "Support"),

              ChamferedContainer(
                text: 'Suggest a feature',
                leadingIcon: Icons.lightbulb_outlined,
                onPressed: () => suggestFeature(context),
              ),
              SizedBox(height: 2),

              SquircleContainer(
                text: 'Report an issue',
                leadingIcon: Icons.alternate_email_outlined,
                onPressed: () => sendEmail(
                  context,
                  subject: 'Qever issue report',
                ),
              ),
              SizedBox(height: 32),

              HeaderText(text: "Legal"),

              ChamferedContainer(
                text: 'Terms of Service',
                leadingIcon: Icons.description_outlined,
                onPressed: () => openLegalPage(
                  context,
                  Uri.parse(termsOfServiceUrl),
                  'Terms of Service',
                ),
              ),
              SizedBox(height: 2),

              SquircleContainer(
                text: 'Privacy Policy',
                leadingIcon: Icons.privacy_tip_outlined,
                onPressed: () => openLegalPage(
                  context,
                  Uri.parse(privacyPolicyUrl),
                  'Privacy Policy',
                ),
              ),
              Spacer(),
              const VersionIndicator(),
              SizedBox(height: 12),
              const DeveloperSignature(),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
