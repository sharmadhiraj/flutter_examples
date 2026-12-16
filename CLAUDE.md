# Flutter Examples

Open source Flutter sample app: 26 one-screen examples for Android, iOS and web, live at https://sharmadhiraj.github.io/flutter_examples/.

## Commands

- `flutter pub get`, `flutter analyze --fatal-infos`, `flutter test`
- `flutter build web --base-href "/flutter_examples/"`, `flutter build apk --debug`, `flutter build ios --simulator --debug`
- Pushing to `master` deploys the web build to GitHub Pages (`.github/workflows/deploy-web.yml`).

## Layout

- `lib/main.dart` only runs the app. `lib/data/` holds the example list (`examples.dart`), API paths and calls, the Shared Preferences store. `lib/models/` plain models. `lib/features/<area>/` one screen per example. `lib/widgets/` shared widgets.
- Add an example: a `*_screen.dart` in its area, then an entry in `lib/data/examples.dart`, a row in the README table, the counts in `llms.txt` (then `cp llms.txt web/llms.txt`) and `web/index.html`.

## Rules

- Double quotes in Dart except `package:` imports. `package:material_ui/material_ui.dart`, never `package:flutter/material.dart`.
- `analysis_options.yaml` is copied from flutter_essentials (this repo does not depend on it).
- No API keys in the repo: examples use keyless APIs.
- Every example must pass the 320 dp, text scale 1.5 smoke test in `test/examples_test.dart`.
