import 'package:material_ui/material_ui.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/features/notes/screens/widgets/developer_sheet.dart';

class DeveloperSignature extends StatelessWidget {
  const DeveloperSignature({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () => DeveloperSheet.show(context),
        style: TextButton.styleFrom(
          foregroundColor: charcoal,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Developed by',
              style: TextStyle(
                fontFamily: 'Recoleta',
                fontStyle: FontStyle.italic,
                fontSize: 12,

                fontWeight: FontWeight.w300,
                color: mutedCharcoal,
              ),
            ),
            const SizedBox(width: 8),
            ClipOval(
              child: Image.asset(
                'assets/images/goodnews-james.jpg',
                width: 22,
                height: 22,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 4),
             Text(
              'Goodnews James',
              style: TextStyle(
                fontFamily: 'Recoleta',
                fontStyle: FontStyle.italic,
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: charcoal.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
