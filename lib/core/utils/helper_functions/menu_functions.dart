import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qever/common/widgets/dialogs/dialogs.dart';
import 'package:qever/core/services/auth_service.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/notes/controllers/notes_provider.dart';
import 'package:qever/features/notes/controllers/trash_controller.dart';
import 'package:qever/features/notes/screens/legal_web_page.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:userorient_flutter/userorient_flutter.dart';

Future<void> suggestFeature(BuildContext context) async {
  if (userOrientApiKey.isEmpty) {
    await showMessageDialog(
      context: context,
      message:
          'Feature suggestions are not configured yet. Set USERORIENT_API_KEY for Qever to enable the suggestion board.',
    );
    return;
  }

  var boardErrorHandled = false;
  void handleBoardError(
    Object error,
    StackTrace stackTrace,
  ) {
    boardErrorHandled = true;
    debugPrint('Could not open feature board: $error');
    debugPrintStack(stackTrace: stackTrace);
    if (!context.mounted) return;

    unawaited(
      showMessageDialog(
        context: context,
        message:
            'Could not open the feature suggestion board. Please try again later.',
      ),
    );
  }

  try {
    final boardNavigation = runZonedGuarded<Future<void>>(
      () => UserOrient.openBoard(context),
      handleBoardError,
    );
    if (boardNavigation != null) await boardNavigation;
  } catch (error, stackTrace) {
    if (!boardErrorHandled) {
      handleBoardError(error, stackTrace);
    }
  }
}

Future<void> sendEmail(
  BuildContext context, {
  String subject = "Subject",
  String body = "Body",
}) async {
  const supportEmail = 'goodnewsjame.dev@gmail.com';
  final subjectQuery = Uri.encodeComponent(subject);
  final bodyQuery = Uri.encodeComponent(body);
  final emailUri = Uri.parse(
    'mailto:$supportEmail?subject=$subjectQuery&body=$bodyQuery',
  );

  try {
    final opened = await launchUrl(
      emailUri,
      mode: LaunchMode.externalApplication,
    );
    if (opened || !context.mounted) return;
  } catch (_) {
    if (!context.mounted) return;
  }

  await showMessageDialog(
    context: context,
    message:
        'No email app is available. Send issue reports to $supportEmail.',
  );
}

Future<void> openExternalLink(
  BuildContext context,
  Uri uri,
  String pageName,
) async {
  try {
    final opened = await launchUrl(
      uri,
      mode: kIsWeb
          ? LaunchMode.platformDefault
          : LaunchMode.inAppWebView,
      webOnlyWindowName: kIsWeb ? '_self' : null,
    );
    if (opened || !context.mounted) return;
  } catch (error, stackTrace) {
    debugPrint('Could not open $pageName: $error');
    debugPrintStack(stackTrace: stackTrace);
    if (!context.mounted) return;
  }

  await showMessageDialog(
    context: context,
    message:
        'Could not open $pageName. Please try again later.',
  );
}

Future<void> openLegalPage(
  BuildContext context,
  Uri uri,
  String pageName,
) async {
  final isMobilePlatform =
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;

  if (!kIsWeb && isMobilePlatform) {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            LegalWebPage(title: pageName, uri: uri),
      ),
    );
    return;
  }

  await openExternalLink(context, uri, pageName);
}

void signOut(BuildContext context) async {
  final notesProvider = Provider.of<NotesProvider>(
    context,
    listen: false,
  );
  final trashController = Provider.of<TrashController>(
    context,
    listen: false,
  );
  final bool shouldLogout =
      await showConfirmationDialog(
        context: context,
        dialog: "Do you want to sign out of the app?",
      ) ??
      false;
  if (shouldLogout && context.mounted) {
    await AuthService.logout();
    await notesProvider.clearAllNotes();

    trashController.clearTrash();

    if (!context.mounted) return;

    Navigator.of(context).pop();
  }
}
