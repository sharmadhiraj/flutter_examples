import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiException implements Exception {
  const ApiException(this.statusCode);

  final int statusCode;

  @override
  String toString() => "The server answered with status $statusCode.";
}

Future<dynamic> getJson(Uri uri) async {
  final http.Response response = await http.get(uri);
  if (response.statusCode != 200) {
    throw ApiException(response.statusCode);
  }
  return json.decode(response.body);
}
