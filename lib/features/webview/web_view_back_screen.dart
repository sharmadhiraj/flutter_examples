import 'package:flutter/foundation.dart';
import 'package:flutter_examples/features/webview/web_unsupported_notice.dart';
import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewBackScreen extends StatefulWidget {
  const WebViewBackScreen({super.key});

  @override
  State<WebViewBackScreen> createState() => _WebViewBackScreenState();
}

class _WebViewBackScreenState extends State<WebViewBackScreen> {
  static final Uri _url = Uri.parse("https://www.google.com/");

  late final WebViewController? _controller = kIsWeb
      ? null
      : (WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..loadRequest(_url));

  @override
  Widget build(BuildContext context) {
    final WebViewController? controller = _controller;
    return PopScope(
      canPop: controller == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goBackOrClose();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: "Back",
            onPressed: _goBackOrClose,
          ),
          title: const Text("Web View With Back"),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: "Reload",
              onPressed: () => controller?.reload(),
            ),
          ],
        ),
        body: controller == null
            ? WebUnsupportedNotice(url: _url)
            : WebViewWidget(controller: controller),
      ),
    );
  }

  Future<void> _goBackOrClose() async {
    final WebViewController? controller = _controller;
    if (controller != null && await controller.canGoBack()) {
      await controller.goBack();
      return;
    }
    if (mounted) Navigator.of(context).pop();
  }
}
