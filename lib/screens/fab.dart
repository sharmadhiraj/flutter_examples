import 'package:material_ui/material_ui.dart';

class FabExampleScreen extends StatelessWidget {
  const FabExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Floating Action Button Example")),
      body: const Center(child: Text("Floating Action Button Example")),
      floatingActionButton: Builder(
        builder: (BuildContext context) {
          return FloatingActionButton(
            child: Container(
              alignment: Alignment.center,
              child: const Icon(Icons.adb),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Hello Floating Action Button!')),
              );
            },
          );
        },
      ),
    );
  }
}
