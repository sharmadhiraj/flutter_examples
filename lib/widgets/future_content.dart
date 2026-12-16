import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';

class FutureContent<T> extends StatelessWidget {
  const FutureContent({
    required this.future,
    required this.onRetry,
    required this.builder,
    super.key,
  });

  final Future<T> future;
  final VoidCallback onRetry;
  final Widget Function(BuildContext context, T data) builder;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) return _buildError(context, snapshot.error!);
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return builder(context, snapshot.requireData);
      },
    );
  }

  Widget _buildError(BuildContext context, Object error) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Something went wrong",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text("$error", textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.md),
            ExampleButton(label: "Retry", onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
