import 'package:google_fonts/google_fonts.dart';
import 'package:qever/common/widgets/buttons/note_back_button.dart';
import 'package:qever/common/widgets/buttons/note_button.dart';
import 'package:qever/common/widgets/text_field/note_form_field.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/validators/validator.dart';
import 'package:qever/features/authentication/controllers/registration_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RecoverPasswordPage extends StatefulWidget {
  const RecoverPasswordPage({super.key});

  @override
  State<RecoverPasswordPage> createState() =>
      _RecoverPasswordPageState();
}

class _RecoverPasswordPageState
    extends State<RecoverPasswordPage> {
  late final TextEditingController emailController;
  GlobalKey<FormState> emailFormKey =
      GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    emailController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left:8.0),
          child: NoteBackButton(),
        ),
        title: Text("Recover Password"),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: Center(
            child: Form(
              key: emailFormKey,
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 120),

                  Text(
                    "Don't worry, it also happens to the best of us!",
                    style: GoogleFonts.manrope(
                      fontSize:20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24),
                  NoteFormField(
                    controller: emailController,
                    fillColor: white,
                    filled: true,
                    labelText: "Email",
                    validator: Validator.emailValidator,
                  ),
                  SizedBox(height: 24),

                  SizedBox(
                    height: 48,
                    child: Selector<RegistrationController, bool>(
                      selector: (_, controller) =>
                          controller.isLoading,
                      builder: (_, isLoading, _) => NoteButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                if (emailFormKey.currentState
                                        ?.validate() ??
                                    false) {
                                  context
                                      .read<
                                        RegistrationController
                                      >()
                                      .resetPassword(
                                        context: context,
                                        email: emailController
                                            .text
                                            .trim(),
                                      );
                                }
                              },
                        child: isLoading
                            ? SizedBox(
                                width: 24,
                                height: 24,
                                child:
                                    CircularProgressIndicator(
                                      color: white,
                                    ),
                              )
                            : Text(
                                "Send me a recovery link!",
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
