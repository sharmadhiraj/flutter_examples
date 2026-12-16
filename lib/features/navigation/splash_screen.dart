import 'dart:async';

import 'package:flutter_examples/data/app_info.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const Duration visibleFor = Duration(seconds: 2);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(SplashScreen.visibleFor, _openNextScreen);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Text(
            appName,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.displaySmall,
          ),
        ),
      ),
    );
  }

  void _openNextScreen() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => const _AfterSplashScreen()),
    );
  }
}

class _AfterSplashScreen extends StatelessWidget {
  const _AfterSplashScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: const Center(child: Text(appName)),
    );
  }
}
