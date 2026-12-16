import 'package:flutter_examples/models/tile_node.dart';
import 'package:material_ui/material_ui.dart';

class ExpansionTilesScreen extends StatelessWidget {
  const ExpansionTilesScreen({super.key});

  static const List<TileNode> _tree = [
    TileNode("Animals", [
      TileNode("Dogs", [TileNode("Dog one"), TileNode("Dog two")]),
      TileNode("Cats", [TileNode("Cat one")]),
    ]),
    TileNode("Plants", [TileNode("Trees"), TileNode("Flowers")]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expansion Tiles")),
      body: ListView(
        children: [for (final TileNode node in _tree) _buildTile(node)],
      ),
    );
  }

  Widget _buildTile(TileNode node) {
    if (node.children.isEmpty) return ListTile(title: Text(node.title));
    return ExpansionTile(
      title: Text(node.title),
      children: [for (final TileNode child in node.children) _buildTile(child)],
    );
  }
}
