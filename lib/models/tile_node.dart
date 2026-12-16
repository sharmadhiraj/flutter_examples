class TileNode {
  const TileNode(this.title, [this.children = const <TileNode>[]]);

  final String title;
  final List<TileNode> children;
}
