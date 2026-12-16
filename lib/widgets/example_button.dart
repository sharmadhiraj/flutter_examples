import 'package:material_ui/material_ui.dart';

class ExampleButton extends StatelessWidget {
  const ExampleButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: ElevatedButton(onPressed: onPressed, child: Text(label)),
    );
  }
}
