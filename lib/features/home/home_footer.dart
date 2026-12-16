import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeFooter extends StatelessWidget {
  const HomeFooter({super.key});

  static final Uri _repositoryUrl = Uri.parse(
    "https://github.com/sharmadhiraj/flutter_examples",
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.sm,
        children: [
          Text(
            "Made by Dhiraj Sharma",
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Semantics(
            button: true,
            label: "Open the source code on GitHub",
            excludeSemantics: true,
            child: TextButton(
              onPressed: () => launchUrl(_repositoryUrl),
              child: const Text("Source on GitHub"),
            ),
          ),
        ],
      ),
    );
  }
}
