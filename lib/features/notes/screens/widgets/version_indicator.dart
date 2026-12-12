import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:qever/core/utils/helper_functions/helper_functions.dart';

class VersionIndicator extends StatefulWidget {
  const VersionIndicator({super.key});

  @override
  State<VersionIndicator> createState() =>
      _VersionIndicatorState();
}

class _VersionIndicatorState
    extends State<VersionIndicator> {
  PackageInfo? _packageInfo;

  static const String _sourceCodeLink =
      'https://github.com/goodnewsjames/qever';

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      if (!mounted) return;
      setState(() => _packageInfo = packageInfo);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final packageInfo = _packageInfo;
    if (packageInfo == null) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () =>
          openLink(context, Uri.parse(_sourceCodeLink)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              'assets/images/app-icon.png',
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Qever ${packageInfo.version} (${packageInfo.buildNumber})',
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              textStyle: textTheme.labelSmall,
              color: charcoal.withValues(alpha: 0.7),
              fontFeatures: const [
                FontFeature.tabularFigures(),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                FontAwesomeIcons.github,
                size: 12,
                color: mutedCharcoal.withValues(alpha: 0.8),
              ),
              SizedBox(width: 4),
              Text(
                "View Source Code",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w300,
                  color: mutedCharcoal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
