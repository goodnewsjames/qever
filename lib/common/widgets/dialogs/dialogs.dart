import 'package:qever/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:qever/common/widgets/dialogs/message_dialog.dart';
import 'package:qever/common/widgets/dialogs/new_tag_dialog.dart';
import 'package:material_ui/material_ui.dart';

Future<String?> showNewTagDialog({
  required BuildContext context,
  String? tag,
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => NewTagDialog(tag: tag),
  );
}

Future<bool?> showConfirmationDialog({
  required BuildContext context,
  required String dialog,
}) {
  return showDialog<bool?>(
    context: context,
    builder: (_) => ConfrimationDialog(dialogText: dialog),
  );
}

Future<bool?> showMessageDialog({
  required BuildContext context,
  required String message,
}) {
  return showDialog<bool?>(
    context: context,
    builder: (_) => MessageDialog(message: message),
  );
}
