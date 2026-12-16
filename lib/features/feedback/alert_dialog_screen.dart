import 'package:flutter_examples/data/app_info.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';

class AlertDialogScreen extends StatelessWidget {
  const AlertDialogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alert Dialog")),
      body: Center(
        child: ExampleButton(
          label: "Show Alert Dialog",
          onPressed: () => _showAlert(context),
        ),
      ),
    );
  }

  Future<void> _showAlert(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(appName),
        content: const Text("Example of a simple alert dialog"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
