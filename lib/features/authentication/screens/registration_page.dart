import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/authentication/controllers/registration_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qever/features/authentication/screens/widgets/authentication_form.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() =>
      _RegistrationPageState();
}

class _RegistrationPageState
    extends State<RegistrationPage> {
  @override
  Widget build(BuildContext context) {
    final registrationController = context
        .watch<RegistrationController>();
    return Selector<RegistrationController, bool>(
      selector: (_, controller) => controller.isLoading,
      builder: (context, isLoading, child) => Stack(
        children: [
          Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              actions: [
                TextButton(
                  onPressed: () => registrationController
                      .authenticateAnonymously(context),
                  child: Text(
                    "Continue as Guest",
                    style: TextStyle(
                      color: charcoal,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: AuthenticationForm(),
            ),
          ),

          if (isLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black26,
                child: Center(
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        40,
                      ),
                      color: white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: CircularProgressIndicator(
                      color: primary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
