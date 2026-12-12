import 'package:firebase_auth/firebase_auth.dart';

String getGreetingName(User? user) {
  if (user == null || user.isAnonymous) {
    return 'there';
  }
  final name = user.displayName?.trim();

  if (name == null || name.isEmpty) {
    return 'there';
  }
  return name.split(RegExp(r'\s+')).first;
}
