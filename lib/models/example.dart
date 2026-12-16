import 'package:material_ui/material_ui.dart';

enum ExampleCategory {
  network("Network and JSON"),
  appBars("App bars and theming"),
  feedback("Dialogs and feedback"),
  navigation("Navigation"),
  layout("Layout"),
  device("WebView, location and storage");

  const ExampleCategory(this.label);

  final String label;
}

class Example {
  const Example({
    required this.title,
    required this.description,
    required this.category,
    required this.builder,
  });

  final String title;
  final String description;
  final ExampleCategory category;
  final WidgetBuilder builder;
}
