import 'package:flutter/gestures.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qever/common/widgets/buttons/note_button.dart';
import 'package:qever/common/widgets/buttons/note_icon_button.dart';
import 'package:qever/common/widgets/buttons/note_icon_button_outlined.dart';
import 'package:qever/common/widgets/text_field/note_form_field.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/validators/validator.dart';
import 'package:qever/features/authentication/controllers/registration_controller.dart';
import 'package:qever/features/authentication/screens/widgets/forget_password_button.dart';

class AuthenticationForm extends StatefulWidget {
  const AuthenticationForm({super.key});

  @override
  State<AuthenticationForm> createState() =>
      _AuthenticationFormState();
}

class _AuthenticationFormState
    extends State<AuthenticationForm> {
  late final RegistrationController registrationController;
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final GlobalKey<FormState> formKey;
  late final FocusNode passwordFocusNode;

  @override
  void initState() {
    super.initState();
    registrationController = context.read();

    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    passwordFocusNode = FocusNode();
    formKey = GlobalKey();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Selector<RegistrationController, bool>(
      selector: (_, controller) =>
          controller.isRegisterMode,
      builder: (_, isRegisterMode, _) {
        final isLinkingGuestNotes =
            isRegisterMode &&
            registrationController.isAnonymousUser &&
            registrationController.hasUserData;

        return Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isRegisterMode ? "Register" : "Sign In",
                textAlign: TextAlign.center,
                style: GoogleFonts.manrope(
                  fontSize: 48,
                  color: primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "In order to Backup your notes to the cloud, you have to Register/ Sign in to the app",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 48),
              if (isRegisterMode) ...[
                NoteFormField(
                  labelText: "Full name",
                  fillColor: white,
                  controller: nameController,
                  textCapitalization:
                      TextCapitalization.words,
                  filled: true,
                  textInputAction: TextInputAction.next,
                  validator: Validator.nameValidator,
                  onChanged: (newValue) {
                    registrationController.fullName =
                        newValue;
                  },
                ),
                SizedBox(height: 8),
              ],
              NoteFormField(
                controller: emailController,
                labelText: "Email address",
                keyboardType: TextInputType.emailAddress,
                fillColor: white,
                filled: true,
                textInputAction: TextInputAction.next,
                validator: Validator.emailValidator,
                onChanged: (newValue) {
                  registrationController.email = newValue;
                },
              ),
              SizedBox(height: 8),
              Selector<RegistrationController, bool>(
                selector: (_, controller) =>
                    controller.isPasswordHidden,
                builder: (_, isPasswordHidden, _) =>
                    NoteFormField(
                      controller: passwordController,
                      focusNode: passwordFocusNode,
                      labelText: "Password",
                      fillColor: white,
                      filled: true,
                      obscureText: isPasswordHidden,
                      suffixIcon: NoteIconButton(
                        icon: isPasswordHidden
                            ? FontAwesomeIcons.eye
                            : FontAwesomeIcons.eyeSlash,
                        onPressed: () {
                          registrationController
                                  .isPasswordHidden =
                              !isPasswordHidden;
                        },
                      ),
                      validator: isRegisterMode
                          ? Validator.passwordValidator
                          : null,
                      onChanged: (newValue) {
                        registrationController.password =
                            newValue;
                      },
                    ),
              ),
              SizedBox(height: 12),
              if (!isRegisterMode) ForgetPasswordButton(),

              SizedBox(
                height: 48,
                child: NoteButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() ??
                        false) {
                      passwordFocusNode.unfocus();
                      registrationController
                          .authenticateWithEmailAndPassword(
                            context,
                          );
                    }
                  },
                  child: Text(
                    isRegisterMode
                        ? isLinkingGuestNotes
                              ? "Link Notes to Account"
                              : "Create My Account"
                        : "Log Me In",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 32),
              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: Text(
                      isRegisterMode
                          ? isLinkingGuestNotes
                                ? "Or link notes using"
                                : "Or register with"
                          : "Or sign in with",
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              SizedBox(height: 32),
              NoteIconButtonOutlined(
                padding: EdgeInsets.symmetric(vertical: 12),
                icon: FontAwesomeIcons.google,
                onPressed: () async {
                  registrationController
                      .authenticateWithGoogle(
                        context: context,
                      );
                },
              ),
              SizedBox(height: 32),
              Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  style: TextStyle(color: grey700),
                  text: isRegisterMode
                      ? "Already have an Account?  "
                      : "Don't have an Account?",
                  children: [
                    TextSpan(
                      text: isRegisterMode
                          ? "Sign in"
                          : " Register",
                      style: TextStyle(
                        color: primary,
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () =>
                            registrationController
                                .toggleIsRegiterMode(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
