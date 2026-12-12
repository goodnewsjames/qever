import 'package:material_ui/material_ui.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/authentication/screens/recover_password_page.dart';

class ForgetPasswordButton extends StatelessWidget {
  const ForgetPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecoverPasswordPage(),
              ),
            );
          },
          child: Text(
            "Forgot password",
            style: TextStyle(
              color: primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 24),
      ],
    );
  }
}
