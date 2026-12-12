import 'package:material_ui/material_ui.dart';
import 'package:qever/common/widgets/buttons/note_back_button.dart';
import 'package:qever/core/utils/constants/constants.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class LegalWebPage extends StatefulWidget {
  const LegalWebPage({
    required this.title,
    required this.uri,
    super.key,
  });

  final String title;
  final Uri uri;

  @override
  State<LegalWebPage> createState() => _LegalWebPageState();
}

class _LegalWebPageState extends State<LegalWebPage> {
  late final WebViewController _controller;
  int _loadingProgress = 0;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (progress) {
            if (mounted) {
              setState(() => _loadingProgress = progress);
            }
          },
          onNavigationRequest: (request) async {
            final uri = Uri.tryParse(request.url);
            if (uri?.scheme == 'mailto') {
              try {
                await launchUrl(
                  uri!,
                  mode: LaunchMode.externalApplication,
                );
              } catch (error) {
                debugPrint(
                  'Could not open email link: $error',
                );
              }
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(widget.uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 64,
        leading: const Padding(
          padding: EdgeInsets.only(left: 8),
          child: NoteBackButton(),
        ),
        title: Text(widget.title, style: TextStyle(fontSize: 18),),
        backgroundColor: splashBackground,
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_loadingProgress < 100)
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: LinearProgressIndicator(),
            ),
        ],
      ),
    );
  }
}
