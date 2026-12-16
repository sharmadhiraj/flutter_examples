import 'package:flutter_examples/data/api_paths.dart';
import 'package:flutter_examples/models/json_list.dart';

class Photo {
  const Photo({required this.id, required this.title});

  factory Photo.fromJson(Map<String, dynamic> json) =>
      Photo(id: json["id"] as int, title: json["title"] as String);

  final int id;
  final String title;

  String get imageUrl => ApiPaths.placeholderImage("photo$id", size: 240);

  static List<Photo> parseList(dynamic list) =>
      parseJsonList(list, Photo.fromJson);
}
