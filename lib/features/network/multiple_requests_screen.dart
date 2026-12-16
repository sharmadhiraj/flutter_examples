import 'package:flutter_examples/data/example_api.dart';
import 'package:flutter_examples/models/photo.dart';
import 'package:flutter_examples/models/post.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/future_content.dart';
import 'package:flutter_examples/widgets/network_picture.dart';
import 'package:material_ui/material_ui.dart';

typedef _Dashboard = ({List<Photo> photos, List<Post> posts});

class MultipleRequestsScreen extends StatefulWidget {
  const MultipleRequestsScreen({super.key});

  @override
  State<MultipleRequestsScreen> createState() => _MultipleRequestsScreenState();
}

class _MultipleRequestsScreenState extends State<MultipleRequestsScreen> {
  late Future<_Dashboard> _dashboard = _loadDashboard();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Multiple Requests")),
      body: FutureContent<_Dashboard>(
        future: _dashboard,
        onRetry: () => setState(() => _dashboard = _loadDashboard()),
        builder: _buildDashboard,
      ),
    );
  }

  Future<_Dashboard> _loadDashboard() async {
    final (List<Photo> photos, List<Post> posts) = await (
      fetchPhotos(limit: 8),
      fetchPosts(limit: 8),
    ).wait;
    return (photos: photos, posts: posts);
  }

  Widget _buildDashboard(BuildContext context, _Dashboard dashboard) {
    return SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        children: [
          _buildHeading(context, "Photos"),
          _buildPhotoStrip(dashboard.photos),
          _buildHeading(context, "Posts"),
          for (final Post post in dashboard.posts)
            ListTile(
              title: Text(
                post.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                post.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeading(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Text(text, style: Theme.of(context).textTheme.titleLarge),
    );
  }

  Widget _buildPhotoStrip(List<Photo> photos) {
    return SizedBox(
      height: 160,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        children: [for (final Photo photo in photos) _buildPhotoCard(photo)],
      ),
    );
  }

  Widget _buildPhotoCard(Photo photo) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: 240,
        child: Stack(
          fit: StackFit.expand,
          children: [
            NetworkPicture(url: photo.imageUrl),
            Align(
              alignment: Alignment.bottomCenter,
              child: ColoredBox(
                color: Colors.black54,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Text(
                    photo.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
