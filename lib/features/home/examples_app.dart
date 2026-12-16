import 'package:flutter_examples/data/app_info.dart';
import 'package:flutter_examples/features/home/home_screen.dart';
import 'package:material_ui/material_ui.dart';

class ExamplesApp extends StatelessWidget {
  const ExamplesApp({super.key});

  static const Color _seedColor = Colors.indigo;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      theme: ThemeData(colorSchemeSeed: _seedColor),
      darkTheme: ThemeData(
        colorSchemeSeed: _seedColor,
        brightness: Brightness.dark,
      ),
      home: const HomeScreen(),
    );
  }
}
