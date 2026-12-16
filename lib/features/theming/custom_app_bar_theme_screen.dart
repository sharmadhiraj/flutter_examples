import 'package:material_ui/material_ui.dart';

class CustomAppBarThemeScreen extends StatelessWidget {
  const CustomAppBarThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text("Custom AppBar Theme")),
        body: const Center(child: Text("This screen has its own AppBar theme")),
      ),
    );
  }
}
