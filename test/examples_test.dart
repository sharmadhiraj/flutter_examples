import 'dart:convert';

import 'package:flutter_examples/data/examples.dart';
import 'package:flutter_examples/features/home/examples_app.dart';
import 'package:flutter_examples/models/example.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Set<String> _needsPlatformPlugin = {
  "Web View",
  "Web View With Back",
  "Location",
};

http.Client _fakeApi() {
  return MockClient((request) async {
    final String host = request.url.host;
    final Object body;
    if (host == "randomuser.me") {
      body = {
        "results": [
          {
            "name": {"first": "Ada", "last": "Lovelace"},
            "picture": {"large": "https://example.com/ada.jpg"},
          },
        ],
      };
    } else if (host == "api.open-meteo.com") {
      body = {
        "hourly": {
          "time": ["2026-12-16T00:00", "2026-12-16T01:00"],
          "temperature_2m": [10.0, 9.5],
        },
      };
    } else if (request.url.path.endsWith("/photos")) {
      body = [
        {"id": 1, "title": "A photo"},
      ];
    } else if (request.url.path.endsWith("/posts")) {
      body = [
        {"id": 1, "title": "A post", "body": "Its body"},
      ];
    } else if (request.url.path.contains("/photos/")) {
      body = {"id": 1, "title": "A photo"};
    } else {
      body = {"id": 1, "title": "A post", "body": "Its body"};
    }
    return http.Response(
      json.encode(body),
      200,
      headers: {"content-type": "application/json"},
    );
  });
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets("home lists every example", (tester) async {
    await tester.pumpWidget(const ExamplesApp());
    expect(find.text("Network and JSON"), findsOneWidget);
    expect(find.text("Network Call Example"), findsOneWidget);
  });

  for (final Example example in examples) {
    if (_needsPlatformPlugin.contains(example.title)) continue;

    testWidgets("${example.title} fits 320 dp at large text", (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await http.runWithClient(() async {
        await tester.pumpWidget(
          MaterialApp(
            home: MediaQuery(
              data: const MediaQueryData(
                size: Size(320, 640),
                textScaler: TextScaler.linear(1.5),
              ),
              child: Builder(builder: example.builder),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));
      }, _fakeApi);

      expect(tester.takeException(), isNull);
    });
  }
}
