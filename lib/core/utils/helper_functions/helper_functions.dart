import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/snackbar/top_snackbar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openLink(BuildContext context, Uri uri) async {
  try {
    final opened = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      showLinkError(context);
    }
  } catch (_) {
    if (context.mounted) {
      showLinkError(context);
    }
  }
}

Future<void> copyEmail(
  BuildContext context,
  String email,
) async {
  await Clipboard.setData(ClipboardData(text: email));
  if (!context.mounted) return;

  showTopSnackBar(
    Overlay.of(context, rootOverlay: true),
    TopSnackBar(),

    displayDuration: const Duration(milliseconds: 200),
    padding: EdgeInsets.symmetric(
      horizontal: 32,
      vertical: 16,
    ),
  );
}



void showLinkError(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Could not open that link'),
    ),
  );
}
