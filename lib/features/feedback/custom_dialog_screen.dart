import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';

class CustomDialogScreen extends StatelessWidget {
  const CustomDialogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Custom Dialog")),
      body: Center(
        child: ExampleButton(
          label: "Show",
          onPressed: () => _showProgressDialog(context),
        ),
      ),
    );
  }

  Future<void> _showProgressDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (context) => const Dialog(child: _ProgressMessage()),
    );
  }
}

class _ProgressMessage extends StatelessWidget {
  const _ProgressMessage();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(strokeWidth: 6),
          ),
          SizedBox(height: AppSpacing.lg),
          Text("Signing up..."),
        ],
      ),
    );
  }
}
