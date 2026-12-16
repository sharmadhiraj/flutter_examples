import 'dart:convert';

import 'package:flutter_examples/data/sample_contacts_json.dart';
import 'package:flutter_examples/models/contact.dart';
import 'package:material_ui/material_ui.dart';

class DynamicKeyJsonScreen extends StatelessWidget {
  const DynamicKeyJsonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Contact> contacts = Contact.parseList(
      json.decode(sampleContactsJson),
    );
    return Scaffold(
      appBar: AppBar(title: const Text("Dynamic Key JSON")),
      body: ListView(
        children: [
          for (final Contact contact in contacts)
            ListTile(
              leading: CircleAvatar(child: Text(contact.id)),
              title: Text(contact.name),
              subtitle: Text(contact.email),
            ),
        ],
      ),
    );
  }
}
