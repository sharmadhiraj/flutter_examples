import 'package:flutter/foundation.dart';
import 'package:flutter_examples/features/webview/web_unsupported_notice.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  static final Uri _url = Uri.parse("https://www.google.com/");

  late final WebViewController? _controller = kIsWeb
      ? null
      : (WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..loadRequest(_url));

  @override
  Widget build(BuildContext context) {
    final WebViewController? controller = _controller;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Web View"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: ExampleButton(
              label: "Open In Browser",
              onPressed: () =>
                  launchUrl(_url, mode: LaunchMode.externalApplication),
            ),
          ),
        ],
      ),
      body: controller == null
          ? WebUnsupportedNotice(url: _url)
          : WebViewWidget(controller: controller),
    );
  }
}
