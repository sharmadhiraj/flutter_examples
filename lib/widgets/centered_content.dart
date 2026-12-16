import 'package:material_ui/material_ui.dart';

class CenteredContent extends StatelessWidget {
  const CenteredContent({required this.child, super.key});

  static const double maxWidth = 720;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
