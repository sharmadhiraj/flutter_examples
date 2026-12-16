import 'package:material_ui/material_ui.dart';

class BottomNavIconSizeScreen extends StatefulWidget {
  const BottomNavIconSizeScreen({super.key});

  @override
  State<BottomNavIconSizeScreen> createState() =>
      _BottomNavIconSizeScreenState();
}

class _BottomNavIconSizeScreenState extends State<BottomNavIconSizeScreen> {
  static const double _iconSize = 36;

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bottom Nav Icon Size")),
      body: Center(child: Text("Icon size: ${_iconSize.round()}")),
      bottomNavigationBar: BottomNavigationBar(
        iconSize: _iconSize,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.cloud), label: "Cloud"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        ],
      ),
    );
  }
}
