import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, debugPrint;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:qever/core/services/hive_service.dart';
import 'package:userorient_flutter/userorient_flutter.dart';

class AuthService {
  AuthService._();

  static final _auth = FirebaseAuth.instance;
  static late final HiveService _hiveService;

  static Future<void> initialize(
    HiveService hiveService,
  ) async {
    _hiveService = hiveService;
    if (kIsWeb) {
      await _auth.setPersistence(Persistence.LOCAL);
    }
  }

  static User? get user => _auth.currentUser;
  static bool get isAuthenticated => user != null;
  static bool get isAnonymousUser =>
      user?.isAnonymous ?? false;
  static bool get hasUserData => _hiveService.hasLocalNotes;
  static Stream<User?> get userStream =>
      _auth.userChanges();
  static bool get isEmailVerified =>
      user?.emailVerified ?? false;

  /// Register
  static Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final currentUser = _auth.currentUser;
    final UserCredential userCredential;
    if (currentUser != null &&
        currentUser.isAnonymous &&
        hasUserData) {
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      // Upgrade user account
      userCredential = await currentUser.linkWithCredential(
        credential,
      );
    } else {
      // create a new account
      userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
    }
    final user = userCredential.user;
    if (user == null) {
      throw Exception(
        'Registration failed. No user was returned.',
      );
    }
    await user.updateDisplayName(fullName);
    await user.sendEmailVerification();
  }

  /// Log in
  static Future<void> login({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// Anonymous Login
  static Future<void> anonymousLogin() async {
    if (user == null) {
      await _auth.signInAnonymously();
    }
  }

  /// Authenticate with Google
  static Future<UserCredential> signInWithGoogle() async {
    final currentUser = _auth.currentUser;

    if (kIsWeb) {
      final provider = GoogleAuthProvider();

      if (currentUser != null &&
          currentUser.isAnonymous &&
          hasUserData) {
        return await currentUser.linkWithPopup(provider);
      }
      return await _auth.signInWithPopup(provider);
    }
    try {
      final GoogleSignInAccount googleUser =
          await GoogleSignIn.instance.authenticate();

      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      if (currentUser != null &&
          currentUser.isAnonymous &&
          hasUserData) {
        return await currentUser.linkWithCredential(
          credential,
        );
      }

      return await _auth.signInWithCredential(credential);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw NoGoogleAccountChosenException();
      }

      throw Exception(
        'Google Sign-In failed: ${e.code} - ${e.description}',
      );
    }
  }

  /// Reset Password
  static Future<void> resetPassword({
    required String email,
  }) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  /// Log out
  static Future<void> logout() async {
    await _auth.signOut();
    try {
      await UserOrient.logout();
    } catch (e) {
      debugPrint('UserOrient sign-out error: $e');
    }

    if (!kIsWeb) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (e) {
        debugPrint('Google sign-out error: $e');
      }
    }
  }
}

class NoGoogleAccountChosenException implements Exception {
  @override
  String toString() => 'No Google account chosen';
}
