import 'dart:math';

import 'package:flutter_examples/data/api_paths.dart';
import 'package:flutter_examples/data/json_api.dart';
import 'package:flutter_examples/models/hourly_temperature.dart';
import 'package:flutter_examples/models/photo.dart';
import 'package:flutter_examples/models/post.dart';
import 'package:flutter_examples/models/random_user.dart';

const int _photoCount = 5000;

Future<Photo> fetchRandomPhoto() async {
  final dynamic body = await getJson(
    ApiPaths.photo(Random().nextInt(_photoCount) + 1),
  );
  return Photo.fromJson(body as Map<String, dynamic>);
}

Future<List<Photo>> fetchPhotos({required int limit}) async =>
    Photo.parseList(await getJson(ApiPaths.photos(limit: limit)));

Future<Post> fetchPost(int id) async {
  final dynamic body = await getJson(ApiPaths.post(id));
  return Post.fromJson(body as Map<String, dynamic>);
}

Future<List<Post>> fetchPosts({required int limit}) async =>
    Post.parseList(await getJson(ApiPaths.posts(limit: limit)));

Future<RandomUser> fetchRandomUser() async {
  final dynamic body = await getJson(ApiPaths.randomUser);
  return RandomUser.fromJson(body as Map<String, dynamic>);
}

Future<List<HourlyTemperature>> fetchHourlyTemperatures() async =>
    HourlyTemperature.parseList(await getJson(ApiPaths.kathmanduForecast));
