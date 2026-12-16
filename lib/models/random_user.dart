class RandomUser {
  const RandomUser({required this.name, this.imageUrl});

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> result =
        (json["results"] as List<dynamic>).first as Map<String, dynamic>;
    final Map<String, dynamic> name = result["name"] as Map<String, dynamic>;
    final Map<String, dynamic> picture =
        result["picture"] as Map<String, dynamic>;
    return RandomUser(
      name: "${name["first"]} ${name["last"]}",
      imageUrl: picture["large"] as String,
    );
  }

  final String name;
  final String? imageUrl;
}
