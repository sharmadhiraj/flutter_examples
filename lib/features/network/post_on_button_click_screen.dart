import 'package:flutter_examples/data/example_api.dart';
import 'package:flutter_examples/models/post.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:flutter_examples/widgets/future_content.dart';
import 'package:material_ui/material_ui.dart';

class PostOnButtonClickScreen extends StatefulWidget {
  const PostOnButtonClickScreen({super.key});

  @override
  State<PostOnButtonClickScreen> createState() =>
      _PostOnButtonClickScreenState();
}

class _PostOnButtonClickScreenState extends State<PostOnButtonClickScreen> {
  Future<Post>? _post;

  @override
  Widget build(BuildContext context) {
    final Future<Post>? post = _post;
    return Scaffold(
      appBar: AppBar(title: const Text("Posts")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: ExampleButton(label: "Call", onPressed: _fetchPost),
          ),
          if (post != null)
            Expanded(
              child: FutureContent<Post>(
                future: post,
                onRetry: _fetchPost,
                builder: _buildPost,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPost(BuildContext context, Post post) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(post.title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        Text(post.body),
      ],
    );
  }

  void _fetchPost() => setState(() => _post = fetchPost(1));
}
