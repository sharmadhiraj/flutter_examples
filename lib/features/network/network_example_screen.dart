import 'package:flutter_examples/data/example_api.dart';
import 'package:flutter_examples/models/photo.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:flutter_examples/widgets/future_content.dart';
import 'package:flutter_examples/widgets/network_picture.dart';
import 'package:material_ui/material_ui.dart';

class NetworkExampleScreen extends StatefulWidget {
  const NetworkExampleScreen({super.key});

  @override
  State<NetworkExampleScreen> createState() => _NetworkExampleScreenState();
}

class _NetworkExampleScreenState extends State<NetworkExampleScreen> {
  late Future<Photo> _photo = fetchRandomPhoto();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Network Example")),
      body: FutureContent<Photo>(
        future: _photo,
        onRetry: _loadAnother,
        builder: _buildPhoto,
      ),
    );
  }

  Widget _buildPhoto(BuildContext context, Photo photo) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            NetworkPicture(url: photo.imageUrl, size: 160),
            const SizedBox(height: AppSpacing.lg),
            Text(
              photo.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSpacing.lg),
            ExampleButton(label: "Another", onPressed: _loadAnother),
          ],
        ),
      ),
    );
  }

  void _loadAnother() => setState(() => _photo = fetchRandomPhoto());
}
