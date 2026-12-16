import 'package:flutter_examples/models/example.dart';
import 'package:material_ui/material_ui.dart';

class ExampleTile extends StatelessWidget {
  const ExampleTile({required this.example, super.key});

  final Example example;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Semantics(
        button: true,
        label: "Open ${example.title} example",
        excludeSemantics: true,
        child: ListTile(
          leading: CircleAvatar(child: Text(example.title[0])),
          title: Text(
            example.title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(example.description),
          onTap: () => _open(context),
        ),
      ),
    );
  }

  void _open(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: example.builder));
  }
}
