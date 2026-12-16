import 'package:flutter_examples/data/example_api.dart';
import 'package:flutter_examples/models/random_user.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/network_picture.dart';
import 'package:material_ui/material_ui.dart';

class PullToRefreshScreen extends StatefulWidget {
  const PullToRefreshScreen({super.key});

  @override
  State<PullToRefreshScreen> createState() => _PullToRefreshScreenState();
}

class _PullToRefreshScreenState extends State<PullToRefreshScreen> {
  final GlobalKey<RefreshIndicatorState> _refreshKey =
      GlobalKey<RefreshIndicatorState>();
  RandomUser _user = const RandomUser(name: "Pull down to load a user");

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _refreshKey.currentState?.show(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pull To Refresh"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Refresh",
            onPressed: () => _refreshKey.currentState?.show(),
          ),
        ],
      ),
      body: RefreshIndicator(
        key: _refreshKey,
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [_buildUser()],
        ),
      ),
    );
  }

  Widget _buildUser() {
    final String? imageUrl = _user.imageUrl;
    return Column(
      children: [
        if (imageUrl == null)
          const Icon(Icons.person_outline, size: 128)
        else
          NetworkPicture(url: imageUrl, size: 128),
        const SizedBox(height: AppSpacing.lg),
        Text(_user.name, textAlign: TextAlign.center),
      ],
    );
  }

  Future<void> _refresh() async {
    try {
      final RandomUser user = await fetchRandomUser();
      if (mounted) setState(() => _user = user);
    } on Exception {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Could not load a user")));
    }
  }
}
