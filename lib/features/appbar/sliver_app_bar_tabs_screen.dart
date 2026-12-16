import 'package:material_ui/material_ui.dart';

class SliverAppBarTabsScreen extends StatelessWidget {
  const SliverAppBarTabsScreen({super.key});

  static const List<String> _tabs = ["Tab 1", "Tab 2", "Tab 3"];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              title: const Text("Sliver AppBar With TabBar"),
              pinned: true,
              expandedHeight: 160,
              bottom: TabBar(
                tabs: [for (final String tab in _tabs) Tab(text: tab)],
              ),
            ),
            SliverFillRemaining(
              child: TabBarView(
                children: [
                  for (final String tab in _tabs) Center(child: Text(tab)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
