import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';

class ReloadStateOnResumeScreen extends StatefulWidget {
  const ReloadStateOnResumeScreen({super.key});

  @override
  State<ReloadStateOnResumeScreen> createState() =>
      _ReloadStateOnResumeScreenState();
}

class _ReloadStateOnResumeScreenState extends State<ReloadStateOnResumeScreen> {
  String _message = "Hello";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reload State On Resume")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_message),
            const SizedBox(height: AppSpacing.md),
            ExampleButton(label: "Go To Next Screen", onPressed: _openSecond),
          ],
        ),
      ),
    );
  }

  Future<void> _openSecond() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const _SecondScreen()),
    );
    if (mounted) setState(() => _message = DateTime.now().toIso8601String());
  }
}

class _SecondScreen extends StatelessWidget {
  const _SecondScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Screen")),
      body: Center(
        child: ExampleButton(
          label: "Go Back",
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}
