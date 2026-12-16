import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class WebUnsupportedNotice extends StatelessWidget {
  const WebUnsupportedNotice({required this.url, super.key});

  final Uri url;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "WebView runs on Android and iOS. In a browser, open the page directly.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            ExampleButton(
              label: "Open In Browser",
              onPressed: () => launchUrl(url),
            ),
          ],
        ),
      ),
    );
  }
}
