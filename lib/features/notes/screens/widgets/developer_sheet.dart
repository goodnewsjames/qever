import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/helper_functions/helper_functions.dart';
import 'package:qever/core/utils/helper_functions/menu_functions.dart';

class DeveloperSheet extends StatelessWidget {
  const DeveloperSheet({super.key});

  static const String _email = 'goodnewsjame.dev@gmail.com';
  static const String _xProfile =
      'https://x.com/Devgoodnews';
  static const String _githubProfile =
      'https://github.com/goodnewsjames';

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const DeveloperSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.viewInsetsOf(
      context,
    ).bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          8,
          16,
          16 + bottomInset,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Material(
            color: splashBackground,
            borderRadius: BorderRadius.circular(30),
            clipBehavior: Clip.antiAlias,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                    CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: white,
                      border: Border.all(color: grey100),
                      borderRadius: BorderRadius.circular(
                        20,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        20,
                      ),
                      child: Image.asset(
                        'assets/images/goodnews-james.jpg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Goodnews James',
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: grey900,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: positiveGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Open to opportunities',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: positiveGreen,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Text(
                    'Open to remote Flutter internships, junior roles, freelance projects and collaborations.',
                    textAlign: TextAlign.center,

                    style: GoogleFonts.manrope(
                      color: mutedCharcoal,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Have an opportunity or project in mind?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: charcoal.withValues(
                        alpha: 0.9,
                      ),
                    ),
                  ),
                  Text(
                    "Get in touch:",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: charcoal.withValues(
                        alpha: 0.9,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  LayoutBuilder(
                    builder: (context, constraints) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth:
                                constraints.maxWidth - 36,
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment:
                                Alignment.centerRight,
                            child: const Text(
                              _email,
                              style: TextStyle(
                                color: primary,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          borderRadius:
                              BorderRadius.circular(30),
                          onTap: () async {
                            await copyEmail(
                              context,
                              _email,
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(
                              4.0,
                            ),
                            child: Icon(
                              Icons.copy_rounded,
                              color: mutedCharcoal,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton.icon(
                      onPressed: () => openLink(
                        context,
                        Uri.parse(_xProfile),
                      ),
                      icon: const Icon(
                        Icons.alternate_email_rounded,
                      ),
                      label: const Text('Follow on X'),
                      style: FilledButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 52,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => openLink(
                        context,
                        Uri.parse(_githubProfile),
                      ),
                      icon: const FaIcon(
                        FontAwesomeIcons.github,
                      ),
                      label: const Text('Visit GitHub'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: grey900,
                        side: const BorderSide(
                          color: grey500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 52,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        sendEmail(
                          context,
                          subject: "Hello Goodnews,",
                          body:
                              "I'm reaching out regarding...",
                        );
                      },

                      icon: FaIcon(
                        FontAwesomeIcons.paperPlane,
                        size: 14,
                        color: charcoal.withValues(
                          alpha: 0.9,
                        ),
                      ),
                      label: const Text('Send me an email'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: grey900,
                        side: const BorderSide(
                          color: grey500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
