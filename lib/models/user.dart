class User {
  const User({required this.name, required this.email, required this.address});

  factory User.fromJson(Map<String, dynamic> json) => User(
    name: json["name"] as String,
    email: json["email"] as String,
    address: json["address"] as String,
  );

  final String name;
  final String email;
  final String address;

  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "address": address,
  };
}
