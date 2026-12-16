import 'package:flutter_examples/data/user_store.dart';
import 'package:flutter_examples/models/user.dart';
import 'package:flutter_examples/widgets/app_spacing.dart';
import 'package:flutter_examples/widgets/example_button.dart';
import 'package:material_ui/material_ui.dart';

class SaveCustomObjectScreen extends StatefulWidget {
  const SaveCustomObjectScreen({super.key});

  @override
  State<SaveCustomObjectScreen> createState() => _SaveCustomObjectScreenState();
}

class _SaveCustomObjectScreenState extends State<SaveCustomObjectScreen> {
  static const UserStore _store = UserStore();
  static const User _sampleUser = User(
    name: "Aaron",
    email: "aaron@gmail.com",
    address: "Wales",
  );

  User? _user;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  @override
  Widget build(BuildContext context) {
    final User? user = _user;
    return Scaffold(
      appBar: AppBar(title: const Text("Save Custom Object")),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          if (user == null)
            const Text("No user saved", textAlign: TextAlign.center)
          else
            ..._buildUser(user),
          const SizedBox(height: AppSpacing.md),
          if (user == null)
            ExampleButton(label: "Save User", onPressed: _saveUser)
          else
            ExampleButton(label: "Delete User", onPressed: _deleteUser),
        ],
      ),
    );
  }

  List<Widget> _buildUser(User user) {
    return [
      ListTile(title: const Text("Name"), subtitle: Text(user.name)),
      ListTile(title: const Text("Email"), subtitle: Text(user.email)),
      ListTile(title: const Text("Address"), subtitle: Text(user.address)),
    ];
  }

  Future<void> _loadUser() async {
    final User? user = await _store.read();
    if (mounted) setState(() => _user = user);
  }

  Future<void> _saveUser() async {
    await _store.save(_sampleUser);
    await _loadUser();
  }

  Future<void> _deleteUser() async {
    await _store.clear();
    await _loadUser();
  }
}
