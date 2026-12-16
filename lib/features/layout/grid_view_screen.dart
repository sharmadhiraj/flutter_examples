import 'package:flutter_examples/data/api_paths.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/network_picture.dart';
import 'package:material_ui/material_ui.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  static const int _imageCount = 30;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Grid View")),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppSpacing.sm),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 140,
          mainAxisSpacing: AppSpacing.xs,
          crossAxisSpacing: AppSpacing.xs,
        ),
        itemCount: _imageCount,
        itemBuilder: (context, index) => Card(
          clipBehavior: Clip.antiAlias,
          child: NetworkPicture(
            url: ApiPaths.placeholderImage("grid$index", size: 200),
          ),
        ),
      ),
    );
  }
}
