import 'dart:convert';

import 'package:flutter_examples/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserStore {
  const UserStore();

  static const String _key = "user";

  Future<User?> read() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String? stored = preferences.getString(_key);
    if (stored == null) return null;
    return User.fromJson(json.decode(stored) as Map<String, dynamic>);
  }

  Future<void> save(User user) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_key, json.encode(user.toJson()));
  }

  Future<void> clear() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.remove(_key);
  }
}
