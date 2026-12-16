import 'package:flutter_examples/models/json_list.dart';

class Post {
  const Post({required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> json) => Post(
    id: json["id"] as int,
    title: json["title"] as String,
    body: json["body"] as String,
  );

  final int id;
  final String title;
  final String body;

  static List<Post> parseList(dynamic list) =>
      parseJsonList(list, Post.fromJson);
}
