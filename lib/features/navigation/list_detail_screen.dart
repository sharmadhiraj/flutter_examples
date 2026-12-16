import 'package:material_ui/material_ui.dart';

class ListDetailScreen extends StatelessWidget {
  const ListDetailScreen({super.key});

  static const List<String> _items = [
    "Android",
    "Flutter",
    "iOS",
    "PHP",
    "Kotlin",
    "Dart",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List")),
      body: ListView(
        children: [
          for (final String item in _items)
            Card(
              child: ListTile(
                title: Text(item),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => _ItemDetailScreen(title: item),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ItemDetailScreen extends StatelessWidget {
  const _ItemDetailScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text("Detail of $title")),
    );
  }
}
