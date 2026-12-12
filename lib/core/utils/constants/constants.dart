//  App-wide colors
import 'package:material_ui/material_ui.dart';

const Color primary = Color(0xFFC39E18);
const Color charcoal = Color(0xFF303238);
const Color mutedCharcoal = Color(0xFF6B7280);
const Color positiveGreen = Color(0xFF398653);
const Color gold = Color(0xFFF4B400);
const Color grey900 = Color(0xFF3E3E3E);
const Color grey700 = Color(0xFF626262);
const Color grey500 = Color(0xFF8E8E8E);
const Color grey300 = Color(0xFFBEBEBE);
const Color grey100 = Color(0xFFE9E9E9);
const Color background = Color(0xFFF1F2F6);
const Color darkBackground = Color(0xFF1C1715);
const Color splashBackground = Color(0xFFF8F8F4);
const Color black = Colors.black;
const Color white = Colors.white;
const String userOrientApiKey = String.fromEnvironment(
  'USERORIENT_API_KEY',
);
const String termsOfServiceUrl =
    'https://qever-note.web.app/terms-of-service/';
const String privacyPolicyUrl =
    'https://qever-note.web.app/privacy-policy/';

const Map<String, String> authExceptionMapper = {
  'email-already-in-use':
      'This email is already taken. Try with a new email or sign in with the provided email!',
  'invalid-email':
      'The provided email address is not valid!',
  'weak-password':
      'Your password is too weak. Try with a strong password!',
  'user-disabled':
      'Account with this email address is disabled!',
  'user-not-found': 'No account with this email address!',
  'wrong-password': 'The provided password is not correct!',
  'INVALID_LOGIN_CREDENTIALS':
      'The provided email or password is not correct!',
  'too-many-requests':
      'Too many requests. Try again later!',
  'network-request-failed':
      'Oops! Looks like you\'re offline. Please check your internet connection and try again.',
  'user-mismatch': 'Prvided credentials do not match!',
  'invalid-credential':
      'Your provider\'s credentials are not valid!',
  'credential-already-in-use':
      'An account already exists with this email address. Sign in with that account to access your existing notes, or use a different Email account to link your guest notes.',
};
