import 'package:material_ui/material_ui.dart';

class FabScreen extends StatelessWidget {
  const FabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Floating Action Button")),
      body: const Center(child: Text("Press the floating action button")),
      floatingActionButton: FloatingActionButton(
        tooltip: "Say hello",
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Hello Floating Action Button!")),
        ),
        child: const Icon(Icons.adb),
      ),
    );
  }
}
