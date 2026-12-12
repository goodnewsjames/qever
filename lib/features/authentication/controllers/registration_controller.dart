import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/common/widgets/dialogs/dialogs.dart';
import 'package:qever/core/services/auth_service.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class RegistrationController extends ChangeNotifier {
  bool _isRegisterMode = true;
  bool get isAnonymousUser => AuthService.isAnonymousUser;
  bool get hasUserData => AuthService.hasUserData;
  bool get isRegisterMode => _isRegisterMode;
  set isRegisterMode(bool value) {
    _isRegisterMode = value;
    notifyListeners();
  }

  bool _isPasswordHidden = true;
  bool get isPasswordHidden => _isPasswordHidden;

  set isPasswordHidden(bool value) {
    _isPasswordHidden = value;
    notifyListeners();
  }

  String _fullName = "";
  set fullName(String value) {
    _fullName = value;
    notifyListeners();
  }

  String get fullName => _fullName.trim();

  String _email = "";
  set email(String value) {
    _email = value;
    notifyListeners();
  }

  String get email => _email.trim();

  String _password = "";
  set password(String value) {
    _password = value;
    notifyListeners();
  }

  String get password => _password;

  bool _isLoading = false;
  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;
  void toggleIsRegiterMode() {
    isRegisterMode = !isRegisterMode;
  }

  String _authErrorMessage(Object error) {
    if (error is FirebaseAuthException) {
      return authExceptionMapper[error.code] ??
          "An unknown error occurred!";
    }

    final errorDetails = error.toString().toLowerCase();
    final networkIndicators = [
      'network',
      'internet',
      'offline',
      'connection',
      'socket',
      'host lookup',
      'timeout',
      'timed out',
      'unreachable',
    ];
    final isNetworkError = networkIndicators.any(
      (indicator) => errorDetails.contains(indicator),
    );

    return isNetworkError
        ? authExceptionMapper['network-request-failed']!
        : "An unknown error occurred!";
  }

  Future<void> authenticateWithEmailAndPassword(
    BuildContext context,
  ) async {
    isLoading = true;

    try {
      if (_isRegisterMode) {
        final shouldSyncGuestNotes =
            AuthService.isAnonymousUser &&
            AuthService.hasUserData;
        final notesProvider = shouldSyncGuestNotes
            ? context.read<NotesProvider>()
            : null;

        await AuthService.register(
          fullName: fullName,
          email: email,
          password: password,
        );

        if (notesProvider != null) {
          await notesProvider.markAllNotesForSync();
        }

        if (!context.mounted) return;

        await showMessageDialog(
          context: context,
          message:
              "A verification link was sent to the provided email address. "
              "Please verify your email to sign in to the app.",
        );
        isRegisterMode = false;
        await AuthService.logout();

        return;
      } else {
        await AuthService.login(
          email: email,
          password: password,
        );

        if (!AuthService.isEmailVerified) {
          if (!context.mounted) return;

          await showMessageDialog(
            context: context,
            message:
                "Your email is not verified yet. A verification link was sent to $email. "
                "Please click the link to verify your email before proceeding.",
          );
          isRegisterMode = false;

          return;
        }
      }

      if (context.mounted) {
        Navigator.of(
          context,
        ).popUntil((route) => route.isFirst);
      }
    } on FirebaseAuthException catch (e) {
      if (!context.mounted) return;

      await showMessageDialog(
        context: context,
        message: _authErrorMessage(e),
      );
    } catch (e, stackTrace) {
      debugPrint('Authentication error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!context.mounted) return;

      await showMessageDialog(
        context: context,
        message: _authErrorMessage(e),
      );
    } finally {
      isLoading = false;
    }
  }

  Future<void> authenticateAnonymously(
    BuildContext context,
  ) async {
    isLoading = true;

    try {
      final currentUser = AuthService.user;

      if (AuthService.isAnonymousUser) {
        if (context.mounted) {
          Navigator.pop(context);
        }
        return;
      }

      if (currentUser != null) return;

      await AuthService.anonymousLogin();
    } catch (e, stackTrace) {
      debugPrint('Anonymous authentication error: $e');
      debugPrintStack(stackTrace: stackTrace);
      if (!context.mounted) return;

      await showMessageDialog(
        context: context,
        message:
            e is FirebaseAuthException &&
                e.code == 'network-request-failed'
            ? 'Internet connection required\n'
                  'Please connect to the internet to get started. '
                  'You can use Qever offline afterwards.'
            : _authErrorMessage(e),
      );
    } finally {
      isLoading = false;
    }
  }

  Future<void> authenticateWithGoogle({
    required BuildContext context,
  }) async {
    isLoading = true;
    try {
      final shouldSyncGuestNotes =
          AuthService.isAnonymousUser &&
          AuthService.hasUserData;
      final notesProvider = shouldSyncGuestNotes
          ? context.read<NotesProvider>()
          : null;

      await AuthService.signInWithGoogle();

      if (notesProvider != null) {
        await notesProvider.markAllNotesForSync();
      }

      if (context.mounted) {
        Navigator.of(
          context,
        ).popUntil((route) => route.isFirst);
      }
    } on NoGoogleAccountChosenException {
      return;
    } on FirebaseAuthException catch (e) {
      if (!context.mounted) return;

      await showMessageDialog(
        context: context,
        message: _authErrorMessage(e),
      );
    } catch (e, stackTrace) {
      debugPrint('Google authentication error: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!context.mounted) return;

      await showMessageDialog(
        context: context,
        message: _authErrorMessage(e),
      );
    } finally {
      isLoading = false;
    }
  }

  Future<void> resetPassword({
    required BuildContext context,
    required String email,
  }) async {
    isLoading = true;
    try {
      await AuthService.resetPassword(email: email);
      if (!context.mounted) return;
      await showMessageDialog(
        context: context,
        message:
            "If an account exists with this email address $email, a password reset link will be sent to your inbox. Please check your email, including your spam or junk folder, and follow the instructions to reset your password.",
      );
      if (!context.mounted) return;
      isRegisterMode = false;
      Navigator.of(context).pop();
    } on FirebaseAuthException catch (e) {
      if (!context.mounted) return;

      showMessageDialog(
        context: context,
        message: _authErrorMessage(e),
      );
    } catch (e, stackTrace) {
      debugPrint('Reset password error: $e');
      debugPrintStack(stackTrace: stackTrace);
      if (!context.mounted) return;
      await showMessageDialog(
        context: context,
        message: _authErrorMessage(e),
      );
    } finally {
      isLoading = false;
    }
  }
}

class NoGoogleAccountChosenException implements Exception {
  const NoGoogleAccountChosenException();
}
