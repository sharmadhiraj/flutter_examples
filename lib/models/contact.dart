class Contact {
  const Contact({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;

  static List<Contact> parseList(dynamic map) =>
      (map as Map<String, dynamic>).entries.map((entry) {
        final Map<String, dynamic> value = entry.value as Map<String, dynamic>;
        return Contact(
          id: entry.key,
          name: value["first_name"] as String,
          email: value["email"] as String,
        );
      }).toList();
}
