import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class AppBarWithTextMenuScreen extends StatelessWidget {
  const AppBarWithTextMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Title"),
        actions: [
          const Center(child: Text("User name")),
          IconButton(
            icon: const Icon(Icons.close),
            tooltip: "Close",
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
    );
  }
}
