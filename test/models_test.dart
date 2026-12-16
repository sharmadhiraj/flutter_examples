import 'package:flutter_examples/models/contact.dart';
import 'package:flutter_examples/models/hourly_temperature.dart';
import 'package:flutter_examples/models/photo.dart';
import 'package:flutter_examples/models/post.dart';
import 'package:flutter_examples/models/random_user.dart';
import 'package:flutter_examples/models/user.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("Photo.parseList reads a JSON list", () {
    final List<Photo> photos = Photo.parseList([
      {"id": 1, "title": "first"},
      {"id": 2, "title": "second"},
    ]);
    expect(photos.map((photo) => photo.title), ["first", "second"]);
    expect(photos.first.imageUrl, contains("photo1"));
  });

  test("Post.parseList reads a JSON list", () {
    final List<Post> posts = Post.parseList([
      {"id": 7, "title": "t", "body": "b"},
    ]);
    expect(posts.single.id, 7);
    expect(posts.single.body, "b");
  });

  test("RandomUser.fromJson reads the first result", () {
    final RandomUser user = RandomUser.fromJson({
      "results": [
        {
          "name": {"first": "Ada", "last": "Lovelace"},
          "picture": {"large": "https://example.com/ada.jpg"},
        },
      ],
    });
    expect(user.name, "Ada Lovelace");
    expect(user.imageUrl, "https://example.com/ada.jpg");
  });

  test("HourlyTemperature.parseList pairs times with temperatures", () {
    final List<HourlyTemperature> temperatures = HourlyTemperature.parseList({
      "hourly": {
        "time": ["2026-12-16T00:00", "2026-12-16T01:00"],
        "temperature_2m": [10, 9.5],
      },
    });
    expect(temperatures, hasLength(2));
    expect(temperatures.last.celsius, 9.5);
    expect(temperatures.last.timeLabel, "01:00");
  });

  test("Contact.parseList uses the dynamic keys as ids", () {
    final List<Contact> contacts = Contact.parseList({
      "91": {"first_name": "George", "email": "george@example.com"},
      "22": {"first_name": "Janet", "email": "janet@example.com"},
    });
    expect(contacts.map((contact) => contact.id), ["91", "22"]);
    expect(contacts.first.name, "George");
  });

  test("User survives a JSON round trip", () {
    const User user = User(
      name: "Aaron",
      email: "aaron@gmail.com",
      address: "Wales",
    );
    final User copy = User.fromJson(user.toJson());
    expect(copy.name, user.name);
    expect(copy.email, user.email);
    expect(copy.address, user.address);
  });
}
