import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';

class SnackBarScreen extends StatelessWidget {
  const SnackBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SnackBar")),
      body: Center(
        child: ExampleButton(
          label: "Show",
          onPressed: () =>
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text("Hello there"))),
        ),
      ),
    );
  }
}
