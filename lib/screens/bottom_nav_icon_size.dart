import 'package:material_ui/material_ui.dart';

class BottomNavIconSize extends StatelessWidget {
  const BottomNavIconSize({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bottom Nav Icon Size")),
      body: const Center(child: Text("Bottom Nav Icon Size")),
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 22,
        items: <BottomNavigationBarItem>[
          const BottomNavigationBarItem(
            label: 'Cloud',
            icon: Icon(
              Icons.cloud,
              color: Colors.red,
            ),
          ),
          const BottomNavigationBarItem(
            label: 'Cloud',
            icon: Icon(Icons.cloud),
          ),
        ],
      ),
    );
  }
}
