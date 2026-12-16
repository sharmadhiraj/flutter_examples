import 'package:flutter_examples/data/app_info.dart';
import 'package:flutter_examples/data/examples.dart';
import 'package:flutter_examples/features/home/example_tile.dart';
import 'package:flutter_examples/features/home/home_footer.dart';
import 'package:flutter_examples/models/example.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/centered_content.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(appName)),
      body: SafeArea(
        top: false,
        child: CenteredContent(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              for (final ExampleCategory category in ExampleCategory.values)
                ..._buildCategory(context, category),
              const HomeFooter(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCategory(BuildContext context, ExampleCategory category) {
    return [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Semantics(
          header: true,
          child: Text(
            category.label,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      ),
      for (final Example example in examples)
        if (example.category == category) ExampleTile(example: example),
    ];
  }
}
